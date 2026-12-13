# E01 • Weryfikacja / Verification

**2026-12-13 · modyfikacja RetroZen wykonana przy współpracy z AI / RetroZen adaptation with AI assistance.** Bazą jest GottaGoFastRAM Rev.B1, Matthew Harlum (LIV2), inspirowany mem68k autorstwa mkl. Oryginalny schemat, logika i JED Rev.B mają zachowane pochodzenie. Original source and attribution are preserved.

[Upstream source at the base commit](https://github.com/LIV2/GottaGoFastRAM/tree/39123aa8ed98395a58ded500990567033de5f7f3) · [Modified documentation location](https://github.com/zenek1963/A500-FastRAM-8MB) · [IDE40 E02](https://github.com/zenek1963/A500-IDE40)

| Sprawdzenie / Check | E01 |
| --- | --- |
| DIP64 | 64/64 numbered pads match IDE40 E02 J1 after 180° rotation in the PCB plane. Pitch 2.54 mm and row spacing 22.86 mm. Finished hole Ø1.40 mm. Copper lands are the Rev.B1 design, nominal 2 mm. |
| Outline | 26.416 × 82.301 mm. Nearest RAM PCB edge to IDE40 E02 body is 9.042 mm in plan. Print the A5 fitting sheet at actual size. |
| Native PCB | 64 socket hole diameters changed from 1.60 to 1.40 mm. Added one ordinary plated GND via near C1. Updated dielectric from 60 mil to 28 mil for the nominal 0.8 mm board. No rerouting of original bus or logic signals. |
| CAM | 7 Gerber X2 layers preserved byte-for-byte from Rev.B1. The native new via fits completely within the original continuous GND copper on each layer. The modified NC adds its plated Ø0.381 mm drill and updates 64 CPU holes. Factory ZIP contains 58 vias, 10 header holes and 64 CPU holes. |
| C1 | On the original Gerbers GND pad 1 of C1 was on an isolated top-layer island. The new tented GND via at X +6.800, Y −56.800 mm from DIP pin 1 joins it to the bottom plane. Pad Ø0.762 mm. Independently re-imported the native board and checked via net, position and drill. |
| CAM connectivity | Shapely and Gerbonara merge positive/negative copper, connect both sides through NC plated coordinates and compare 276 native pad records to the resulting copper islands. The default J1 1–2 strap is an intentional connection. 91 named nets after this strap, zero open pin nets and zero unexpected shorts. This check covers pin-to-pin connectivity. |
| RTL | Bus-level Icarus Verilog simulation passed for 8 MiB AutoConfig, configured range endpoints, isolated IDE address, upper/lower byte strobes, bus release and the RAM-disable feedback loop. No DRAM timing model or post-fit timing run. |
| JED | Unmodified upstream Rev.B, 46,656 fuses, checksum 6B05. SHA-256 in firmware guide. |
| 3D | Top and bottom come from the E01 PCB. The stack view seats the E01 board at an illustrative 4.8 mm above the upper copper surface of IDE40 E02. Socket engagement, shunt access and case clearances depend on the parts fitted. |
| KiCad import | The inspection copy is supplementary. Native CircuitMaker is the editable PCB authority. KiCad 10.0.8 reports zero unconnected items after the ECO. Its generic imported design rules still report clearance/width, mask, library/pad, silkscreen and J1 strap flags. Fabrication artwork comes from the source CAM plus the checked NC update. |
| Hardware | First assembly, analogue timing, memory retention, IDE interoperability, PiStorm/Emu68 and case closure remain to be verified on a real A500. |

Weryfikacja CAM odtwarzalna z katalogu głównego projektu / Reproduce the artwork check from the extracted project root:

```sh
python -m pip install gerbonara shapely
python Verification/check_cam.py Fabrication/A500_FastRAM_8MB_E01_JLCPCB.zip Verification/board_pins.json
```

**Licencje / Licences.** Hardware and modified documentation, CERN OHL v1.2. Upstream CPLD code © 2020 Matthew Harlum, GPL-3.0-or-later. The regression test is GPL-3.0-or-later. Licence texts are in Licenses/. The native board, schematic and rendered original legends keep their author markings. The nominal assembly models are for fit review. The underlying IDE40 preview includes packages from the KiCad 3D library.

[Hardware licence](../Licenses/CERN-OHL-1.2.txt) · [GNU GPL](../Licenses/GPL-3.txt) · [Nexperia U4 package information](https://assets.nexperia.com/documents/data-sheet/74LVC2G17_Q100.pdf)
