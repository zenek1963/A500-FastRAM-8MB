"""Check electrical connected components in the delivered copper and plated drill artwork."""
from pathlib import Path
import tempfile, zipfile, json, re, collections, itertools, argparse
from gerbonara import GerberFile
from gerbonara.utils import MM
from shapely import unary_union,STRtree,make_valid
from shapely.geometry import Polygon, Point, LineString, box, GeometryCollection
ap=argparse.ArgumentParser();ap.add_argument('archive');ap.add_argument('pinmap');args=ap.parse_args()
def geometry(p):
 t=type(p).__name__
 if t=='ArcPoly':return make_valid(Polygon(p.approximate_arcs(max_error=0.0005).outline))
 if t=='Circle':return Point(p.x,p.y).buffer(p.r,quad_segs=40)
 if t=='Line':return LineString([(p.x1,p.y1),(p.x2,p.y2)]).buffer(p.width/2,quad_segs=40)
 if t=='Rectangle' and not p.rotation:return box(p.x-p.w/2,p.y-p.h/2,p.x+p.w/2,p.y+p.h/2)
 raise ValueError(f'Unsupported primitive {p}')
def islands(shape):
 if shape.geom_type=='Polygon':return [shape]
 return [part for g in getattr(shape,'geoms',[])for part in islands(g)]
def render(f):
 all_cu=GeometryCollection()
 ops=(p for obj in GerberFile.open(f).objects for p in obj.to_primitives(MM))
 for add,group in itertools.groupby(ops,key=lambda p:p.polarity_dark):
  batch=unary_union([geometry(p)for p in group]);all_cu=(all_cu.union(batch)if add else all_cu.difference(batch))
 return islands(all_cu)
def plated(s):
 x=y=0
 for line in s.splitlines():
  if line.startswith(('X','Y')):
   for axis,value in re.findall(r'([XY])(-?\d+)',line):
    pos=(1 if value[0]!='-' else -1)*int(value.lstrip('-').ljust(7,'0'))*25.4/100000
    if axis=='X':x=pos
    else:y=pos
   yield Point(x,y)
with tempfile.TemporaryDirectory()as d,zipfile.ZipFile(args.archive)as z:
 parts=[]
 for name in ('Top','Bot'):
  f=Path(d)/f'{name}.gbr';f.write_bytes(z.read(f'PCB1_Copper_Signal_{name}.gbr'));parts.append(render(f))
 tree=[STRtree(part)for part in parts]
 def at(layer,p):
  ids=tree[layer].query(p,predicate='intersects')
  if len(ids)!=1: raise ValueError(f'{p} on layer {layer} has {len(ids)} islands')
  return int(ids[0])+ (len(parts[0]) if layer else 0)
 par=list(range(sum(map(len,parts))))
 def find(i):
  while par[i]!=i:par[i]=par[par[i]];i=par[i]
  return i
 holes=list(plated(z.read('FastRAM_E01_PTH.drl').decode()))
 for p in holes:
  a,b=at(0,p),at(1,p);par[find(a)]=find(b)
 nets=collections.defaultdict(set);regions=collections.defaultdict(set)
 pads=json.loads(Path(args.pinmap).read_text())
 for pad in pads:
  n=pad['net']
  if not n:continue
  # The default J1 1-2 trace deliberately straps the resistor to ground.
  if n=='NetJ1_2':n='GND'
  region=find(at(int(pad['side']=='B'),Point(*pad['xy'])))
  nets[n].add(region);regions[region].add(n)
 opens={n:sorted(reg) for n,reg in nets.items() if len(reg)>1}
 shorts={str(r):sorted(n) for r,n in regions.items() if len(n)>1}
 print(json.dumps({'pcb':'E01','pad_records':len(pads),'named_nets_after_J1_strap':len(nets),'plated_holes':len(holes),'open_pin_nets':opens,'shorted_pin_nets':shorts},indent=2))
 if opens or shorts:raise SystemExit(1)
