# VHDL Übungen mit Xilinx ISE

Meine VHDL-Übungen aus Design integrierter Schaltungen (DiS 1) und System on Chip, M.Sc. Mechatronik, FH Wiener Neustadt, 2025/26. Jede Schaltung hat eine Testbench und wurde in ISim simuliert. Dazu die Notizen, wie ISE 14.7 auf Windows 11 läuft.

## Übungen

`projects/Design_integrierter_Schaltungen_Uebungen/`

- `1_1_Kombinatorische_Logik`: NAND, Decoder 1 aus 4, Encoder dezimal <-> binär, Gray <-> binär, Multiplexer 1 aus 8, Demultiplexer 1 zu 4, Addierer, ALU
- `1_2_Sequentielle_Logik`: Aufwärtszähler, Universalzähler, 1-Phasen- und 3-Phasen-PWM, ladbares Schieberegister, Serial-in-parallel-out Register, Pulsgenerator
- `SPI_TX`: SPI-Sender

`projects/Soc_Uebungen/`

- `Uebung_21_Zaehler_Anzeige`: Zähler auf 7-Segment-Anzeige
- `Uebung_221_Signalgenerator`: Signalgenerator
- `Uebung_22_Stopuhr`: Stoppuhr, ausgebaut im eigenen Repo [Stopuhr](https://github.com/Mohammed87FS/Stopuhr)

Die Dateien sind nummeriert in der Reihenfolge der Aufgaben, `00_my_components.vhd` ist das Package mit den Komponenten. Jeder Ordner hat ein eigenes README.

`FHWN_VHDL_Library/` ist die Bibliothek aus der Lehrveranstaltung (Zähler, Flipflops, 7-Segment-Decoder, ADC/DAC-Treiber MCP3201/MCP4821, UART, Datei-I/O), die die Übungen benutzen.

## ISE 14.7 auf Windows 11

ISE 14.7 ist von 2013 und läuft nicht mehr direkt auf Windows 11. Was funktioniert hat: die ISE 14.7 VM von Xilinx (Oracle Linux) in VirtualBox.

1. VirtualBox installieren (`install_virtualbox.ps1`), ISE 14.7 VM von der Xilinx Seite laden und importieren
2. In der VM unter Shared Folders den `projects` Ordner eintragen, Auto-mount an
3. In der VM liegt der Ordner dann unter `/media/sf_projects`, eventuell den User noch in die Gruppe `vboxsf` aufnehmen
4. ISE starten, Projekt (`.xise`) öffnen, Testbench auswählen, Simulate Behavioral Model

Vorher hatte ich es mit WSL2 und einer manuellen Installation probiert (`setup_wsl_ubuntu.ps1`, `scripts/install_ise.sh`), die VM war einfacher.

Für neue Projekte wäre Vivado die bessere Wahl, ISE braucht man nur noch für alte FPGAs wie die Spartan-6 im Labor.
