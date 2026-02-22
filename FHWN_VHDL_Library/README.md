# FHWN VHDL Library

Zentrale VHDL-Bibliothek für alle Projekte in diesem Workspace.

## Verwendung

Alle Projekte (Signalgenerator, Stopuhr, Zaehler_Anzeige, etc.) referenzieren diese Library über relative Pfade in ihren `.xise` Projektdateien.

## Inhalt

- **FHWN_package.vhd** – Package mit Komponentendeklarationen
- **pre_scaler**, **counter_4bit**, **counter_N_bit**, **counter_modulo_N**
- **D_FF**, **T_FF**, **RS_FF**
- **decoder_7_segment**
- **MCP3201**, **MCP4821** (ADC/DAC)
- **UART_Tx**, **UART_Rx**
- **Read_from_File**, **Write_to_File**
- Test Benches
