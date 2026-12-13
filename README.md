# A500 FastRAM 8 MB · RetroZen

| Wersja / Version | Płytka / Board | Pobierz / Download |
| --- | --- | --- |
| **[ALFA 1.0 E02](E02/README.md)** | Nowa PCB RetroZen dla IDE40 i PiStorma B/X, zgodna pinowo z oryginalnym wsadem LIV2 / New RetroZen stack PCB for IDE40 and PiStorm B/X, pin-compatible with original LIV2 firmware | [Pełny projekt / Full project](E02/RetroZen_FastRAM_8MB_E02_MASTER.zip) · [Pliki produkcyjne / Fabrication](E02/Fabrication/) · [3D](E02/Docs/3D/) |
| **[ALFA 1.0 E01](#a500-fastram-8-mb--alfa-10-e01)** | Wcześniejsza adaptacja płytki GottaGoFastRAM B1 / Earlier adaptation of the GottaGoFastRAM B1 PCB | [Projekt E01 / E01 project](A500_FastRAM_8MB_E01_MASTER.zip) |

**Obie wersje mają status prototypu do testów. / Both versions are prototypes for testing.**

[![RetroZen E02](E02/Docs/3D/RetroZen_E02_top.png)](E02/README.md)

## A500 FastRAM 8 MB • ALFA 1.0 E01

**Prototyp do testów / Prototype for testing** · Amiga 500 · DIP64 · AutoConfig · XC9572XL

| Pobierz / Download | Zawartość / Contents |
| --- | --- |
| [Pełny projekt E01 / Full project ZIP](A500_FastRAM_8MB_E01_MASTER.zip) | Native CircuitMaker PCB and schematic, KiCad inspection copy, CPLD source, JED, BOM, fabrication, 3D and verification |
| [Gerber + drill / JLCPCB](Fabrication/A500_FastRAM_8MB_E01_JLCPCB.zip) | 2 layers · FR-4 · 0.8 mm · 1 oz |
| [Złożenie STEP / Assembly STEP](Docs/3D/A500_FastRAM_E01_STEP.zip) | Model płytki z obsadą / Populated board model |
| [Przymiarka 1:1 / Fit sheet](Docs/Fit_E01_1to1.pdf) | A5 landscape · 100% |
| [Instrukcja testera / Tester guide](Docs/Tester_PL_EN.md) · [BOM](Docs/BOM.csv) | Montaż, JTAG, zworka i próby z IDE / Assembly, JTAG, switch and IDE testing |
| [Wsad Rev.B / Rev.B JED](Firmware/Binaries/gottagofast_rev_b.jed) · [ISE / RTL](Firmware/README.md) | A500 8 MB · XC9572XL-10-VQ64 |
| [Schemat / Schematic](Docs/Schematic_B1.pdf) · [Raport / Verification](Docs/Engineering.md) | Base circuit, E01 changes, limits and reproduction steps |

## Polski

Moduł dodaje 8 MB Fast RAM do Amigi 500. W kanapce montuje się go w kolejności **A500 → IDE40 E02 → FastRAM E01 → MC68000**. Raster i numerację wszystkich 64 styków sprawdzono względem gniazda w IDE40 E02. Od krawędzi RAM do korpusu IDE zostaje 9,04 mm w rzucie z góry.

Na J3 dwa środkowe piny służą do wyłączenia pamięci. Przy samodzielnym module otwarta zworka włącza RAM, zamknięta przed włączeniem zasilania wyłącza RAM. Pierwszy test wykonaj z fabrycznym 68000. Wariant z PiStorm B/X i Emu68 wymaga oddzielnej próby. Wysokość zestawu zależy od dobranych listew i wymaga przymiarki pod klawiaturą.

## English

The board adds 8 MB of AutoConfig Fast RAM to an Amiga 500. The intended order is **A500 → IDE40 E02 → FastRAM E01 → MC68000**. All 64 numbered contacts were checked against IDE40 E02. The RAM board clears the IDE header body by 9.04 mm in the PCB plane.

With standalone AutoConfig, leave the two middle J3 pins open to enable RAM, or fit a shunt with the machine powered off to disable it on startup. Start testing with a stock MC68000. PiStorm B/X and Emu68 are separate hardware test cases. Selected sockets determine the stack height and keyboard clearance.

## 3D

| Góra / Top | Spód / Underside |
| --- | --- |
| [![Góra / Top](Docs/3D/A500_FastRAM_E01_top.png)](Docs/3D/A500_FastRAM_E01_top.png) | [![Spód / Bottom](Docs/3D/A500_FastRAM_E01_bottom.png)](Docs/3D/A500_FastRAM_E01_bottom.png) |

[![FastRAM E01 + IDE40 E02](Docs/3D/A500_FastRAM_E01_IDE40.png)](Docs/3D/A500_FastRAM_E01_IDE40.png)

**Pochodzenie / Credits.** Projekt bazowy GottaGoFastRAM Rev.B1 i kontroler CPLD / Base board and CPLD controller by Matthew Harlum (LIV2), inspired by mkl's mem68k. Adaptacja RetroZen wykonana przy współpracy z AI / RetroZen adaptation with AI assistance, 2026-12-13. E01 changes the 64 socket drills, connects the C1 ground island, sets the thin PCB stack-up and documents fit and testing with IDE40 E02. Original labels are retained. Hardware and documentation CERN OHL v1.2, CPLD GPL-3.0-or-later.

[LIV2/GottaGoFastRAM](https://github.com/LIV2/GottaGoFastRAM) · [RetroZen A500-IDE40](https://github.com/zenek1963/A500-IDE40)
