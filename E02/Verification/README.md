# E02 · Weryfikacja / Verification

| Kontrola / Check | Wynik / Result |
| --- | --- |
| [ERC](ERC.json) · [DRC i parytet / DRC and parity](DRC.json) | 0 zgłoszeń, 0 przerw, 0 różnic schemat–PCB / 0 findings, 0 unconnected items, 0 schematic discrepancies |
| [Przypisania kontrolera / Controller I/O](LIV2_IO.csv) | 52/52 pinów XC9572XL zgodnych z UCF / 52 of 52 package pins match the UCF |
| [Plik programujący / JED](JED.json) | Original LIV2 Rev.B 8 MB, 46,656 fuses, checksum 6B05, identical SHA-256 |
| B1 → E02 | 224 piny łącznie dla DIP64, CPLD, DRAM i trzech buforów / 224 pins across the CPU socket, CPLD, DRAM and three buffers |
| [Test magistrali / Bus simulation](simulation.txt) · [Testbench](autoconfig_E02_tb.v) | AutoConfig, dolna i górna granica okna, górny/dolny bajt, izolacja adresu IDE, wejście CFGIN, ON/OFF / AutoConfig, RAM window boundaries, byte lanes, IDE address isolation, external CFGIN, enable/disable |
| [Kontrola plików produkcyjnych / CAM check](PCB_Fabrication.json) | 9 warstw Gerber X2, 227 wierceń sprawdzonych z PCB, w tym 64 dla DIP64 / 9 Gerber X2 layers, 227 drills matched to PCB including 64 socket holes |
| [Geometria złożenia / Assembly geometry](stack_XY.json) | 64/64 pozycje i numery styków DIP, obrysy PiStorm B/X i złączy IDE40 / all 64 socket pads by position and number, PiStorm B/X envelopes and IDE40 connectors |

PL · W symulacji sprawdzono sygnały sterujące dla wybranych cykli. Pełny test zapisu/odczytu wzorców na wszystkich 8 MB, opóźnienia rzeczywistej pamięci i pomiar luzu po złożeniu należą do uruchomienia prototypu. Najmniejszy luz w rzucie między zespołem RAM a dolnymi, wysokimi złączami IDE40 wynosi 0,78 mm przy J4. Złącze JP1 ma w rzucie 0,685 mm do obwiedni górnego PiStorma X i 0,807 mm do PiStorma B. W modelu złożenia przyjęto spód laminatu RAM 4,8 mm i spód PiStorma 10,4 mm nad górną powierzchnią IDE40. Należy zmierzyć komplet z rzeczywistymi stykami obu modułów.

EN · The testbench checks control signals on selected bus transactions. A full walking-pattern test across all 8 MB, real DRAM timing and assembled clearances remain hardware tests. The smallest plan-view clearance to the lower IDE40 connectors is 0.78 mm at J4. The selector header clears the upper PiStorm X envelope by 0.685 mm and PiStorm B by 0.807 mm. The assembly illustration places the RAM PCB underside 4.8 mm and the PiStorm PCB underside 10.4 mm above the IDE40 top surface. Measure the stack with the actual contacts fitted.

[Uruchomienie / Bring-up](../Docs/Tester_PL_EN.md) · [Powtórzenie symulacji / Reproduce the simulation](../Firmware/README.md)
