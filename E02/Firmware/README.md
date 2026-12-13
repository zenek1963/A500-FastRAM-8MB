# XC9572XL • A500 8 MB • Rev.B / B1 · E02

PL · Gotowy plik LIV2 znajduje się w `Binaries/gottagofast_rev_b.jed`. Wybierz XC9572XL-10-VQ64 w ISE/iMPACT, odczytaj identyfikator JTAG, zaprogramuj układ i wykonaj Verify. PL/EN opis złącza w instrukcji testera. Źródła i ograniczenia pinów pochodzą z tego samego publicznego wydania. Nie wykonano nowego fitu E02 w ISE.

EN · The bundled upstream JED is for A500 8 MB Rev.B/B1. Identify the XC9572XL-10-VQ64 over JTAG, program and verify using iMPACT. Use the E02 J2 pinout in the tester guide. The upstream RTL, pin constraints and Makefile are supplied. A new ISE fit for E02 has not been run.

SHA-256 `c6307e3076cd8da65e6880283d939b209e638cdd75a1a16c768f7f5510298efd` · QF 46656 · fuse checksum 6B05.

Aby przebudować wsad / To rebuild under Linux with Xilinx ISE 14.7 on PATH, run from Firmware/RTL in a **working copy** (force rebuilding even when the supplied JED exists). Set the serial explicitly for a ZIP download without Git metadata.

```sh
make -B SERIAL=39123aa8 ../Binaries/gottagofast_rev_b.jed
```

Własny build może mieć inny numer seryjny i metadane. / A rebuild can have a different serial and build metadata. Testy RTL / RTL regression, from the project root:

```sh
iverilog -g2012 -s autoconfig_tb -Dmakedefines -Dautoconfig -Drev_b "-DSERIAL=32'h00000001" -o /tmp/a500-fast-rtl Firmware/RTL/gottagofast.v Verification/autoconfig_E02_tb.v
vvp /tmp/a500-fast-rtl
```
