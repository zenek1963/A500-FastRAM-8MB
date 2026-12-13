# RetroZen FastRAM 8 MB dla Amigi 500 · ALFA 1.0 E02

**Prototyp do testów / Prototype for testing** · KiCad 10 · XC9572XL · oryginalny wsad LIV2 Rev.B / original LIV2 Rev.B JED

| Pobierz / Download | Zawartość / Contents |
| --- | --- |
| [Pełny projekt E02 / Full project ZIP](RetroZen_FastRAM_8MB_E02_MASTER.zip) | KiCad, wsad, RTL, BOM, Gerbery, 3D i raporty / KiCad, firmware, BOM, fabrication, 3D and verification |
| [Gerber + wiercenia / JLCPCB](Fabrication/RetroZen_FastRAM_8MB_E02_JLCPCB.zip) | 4 warstwy / layers · FR-4 · 0.8 mm |
| [Model STEP z elementami / Populated STEP](Docs/3D/RetroZen_FastRAM_E02_STEP.zip) | Płytka, styki DIP64 i zworka w pozycji ON / Board, DIP64 contacts and shunt in the ON position |
| [STEP całej kanapki / Full stack STEP](Docs/3D/RetroZen_E02_IDE40_PiStormX_STEP.zip) | IDE40 E02 + FastRAM E02 + PiStorm X A500 |
| [Przymiarka 1:1 / Fit sheet](Docs/RetroZen_E02_fit_1to1.pdf) · [Schemat / Schematic](Docs/RetroZen_E02_schematic.pdf) | Geometria DIP64, IDE40 i PiStorm / Socket, IDE40 and PiStorm geometry |
| [Instrukcja testera PL/EN](Docs/Tester_PL_EN.md) · [BOM](Docs/BOM.csv) | Montaż, programowanie JTAG i próby z PiStormem / Assembly, JTAG programming and PiStorm testing |
| [Wsad Rev.B / Rev.B JED](Firmware/Binaries/gottagofast_rev_b.jed) · [Źródła i ISE / Sources and ISE](Firmware/README.md) | XC9572XL-10-VQ64 · A500 · 8 MB |
| [Piny CPLD / CPLD pin map](Verification/LIV2_IO.csv) · [PCB](Verification/PCB_Fabrication.json) · [Mechanika / Mechanics](Verification/stack_XY.json) | Raporty z obliczeń i narzędzi CAD / CAD and verification results |

## Polski

E02 to nowa płytka RetroZen dla kanapki A500 → IDE40 E02 → FastRAM E02 → MC68000 lub PiStorm B/X A500. Schemat w KiCadzie, obrys, rozmieszczenie, prowadzenie ścieżek i zworkę zaprojektowano od zera. Kontroler i jego wsad pochodzą z GottaGoFastRAM Rev.B autorstwa Matthew Harluma (LIV2). U2 to 3,3-woltowa pamięć **EDO K4E641612D-T, 4 M × 16, TSOP-II 50**. Na U6 przewidziano AMS1117-3.3 w SOT-223.

Obrys ma **36,40 × 85,50 mm**, a gniazdo przelotowe ma raster 2,54 mm, rozstaw rzędów 22,86 mm i otwory Ø1,40 mm. Po prawej stronie zostaje 7,83 mm od płytki RAM do korpusu IDE40. Nasadka zworki wystaje o 7,97 mm poza krótką krawędź obu PiStormów. Ustaw **JP1 1–2, aby włączyć RAM, lub 2–3, aby go wyłączyć**, zawsze przy wyłączonej Amidze. Do wyłączenia potrzebna jest nasadka w pozycji 2–3.

Sprawdzono cyfrowo 52 przypisania I/O, 224 piny podstawowego układu względem B1, symulację AutoConfig i połączenia PCB ze schematem. Pierwsze uruchomienie z MC68000, pełny test pamięci, zgodność z daną konfiguracją Emu68 i wysokość kanapki pod klawiaturą czekają na pomiar prototypu.

## English

E02 is a new RetroZen board for the A500 → IDE40 E02 → FastRAM E02 → MC68000 or PiStorm B/X A500 stack. The KiCad schematic, outline, placement, routing and accessible selector were created from scratch. The controller and firmware are Matthew Harlum's (LIV2) GottaGoFastRAM Rev.B design. U2 is **3.3 V K4E641612D-T asynchronous EDO DRAM, 4 M × 16, 50-pin TSOP-II**. U6 is an AMS1117-3.3 in SOT-223.

The board measures **36.40 × 85.50 mm**. The pass-through socket uses a 2.54 mm pitch, 22.86 mm row spacing and 1.40 mm finished holes. In the CAD overlay the RAM PCB clears the IDE40 header body by 7.83 mm. The shunt extends 7.97 mm past the short edge of either PiStorm. With the Amiga powered off, **fit JP1 on 1–2 for RAM ON, or 2–3 for RAM OFF**. Use the shunt in position 2–3 to disable the memory.

Verification covers all 52 CPLD pin constraints, 224 core circuit pins against B1, AutoConfig bus simulation and PCB-to-schematic parity. First power-on with a stock MC68000, full memory testing, real Emu68 compatibility and clearance under the keyboard are pending hardware tests.

## Widoki 3D / 3D views

| Góra / Top | Spód / Underside |
| --- | --- |
| [![Góra](Docs/3D/RetroZen_E02_top.png)](Docs/3D/RetroZen_E02_top.png) | [![Spód](Docs/3D/RetroZen_E02_bottom.png)](Docs/3D/RetroZen_E02_bottom.png) |

| FastRAM + IDE40 E02 | PiStorm X A500 + FastRAM + IDE40 |
| --- | --- |
| [![RAM and IDE](Docs/3D/RetroZen_E02_IDE40.png)](Docs/3D/RetroZen_E02_IDE40.png) | [![PiStorm X A500 z żeńskim gniazdem GPIO J2 na górze / top-entry female GPIO socket](Docs/3D/RetroZen_E02_PiStormX_IDE40_GPIO_SOCKET_TOP.png)](Docs/3D/RetroZen_E02_PiStormX_IDE40_GPIO_SOCKET_TOP.png) |

Na górze PiStorma X zamontowane jest **żeńskie gniazdo GPIO J2, 2 × 20, raster 2,54 mm**. Piny Raspberry Pi wchodzą w gniazdo od góry. W modelu przyjęto korpus o wysokości 8,5 mm. / PiStorm X carries a **top-entry female GPIO socket J2, 2 × 20, 2.54 mm pitch**. The Raspberry Pi header plugs into it from above. The model uses an illustrative 8.5 mm socket body.

Projekt PCB RetroZen opracowany przy współpracy z AI. / RetroZen PCB developed with AI assistance. [Autorzy, pochodzenie i licencje / Credits, provenance and licences](Licenses/README.md)
