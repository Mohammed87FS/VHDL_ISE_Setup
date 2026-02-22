# 1.1 Kombinatorische Logik – DiS 1 Übungen

## Variante A: Alle VHDL-Dateien in src/

Alle VHDL-Quelldateien liegen zentral im Ordner `src/`:

```
1_1_Kombinatorische_Logik/
├── src/
│   ├── 00_my_components.vhd      ← Package mit allen Komponentendeklarationen
│   ├── 01_nicht_und.vhd          ← 1.1.1 NAND-Gatter
│   ├── 01_nicht_und_tb.vhd
│   ├── 02_decoder_1_aus_4.vhd    ← 1.1.2 1-aus-4 Decoder
│   ├── 02_decoder_1_aus_4_tb.vhd
│   ├── 03_encoder_dezimal_zu_binaer.vhd
│   ├── 03_encoder_dezimal_zu_binaer_tb.vhd
│   ├── 04_encoder_binaer_zu_dezimal.vhd
│   ├── 04_encoder_binaer_zu_dezimal_tb.vhd
│   ├── 05_encoder_gray_to_binary.vhd
│   ├── 05_encoder_gray_to_binary_tb.vhd
│   ├── 06_encoder_binary_to_gray.vhd
│   ├── 06_encoder_binary_to_gray_tb.vhd
│   ├── 07_multiplexer_1_aus_8.vhd
│   ├── 07_multiplexer_1_aus_8_tb.vhd
│   ├── 08_demultiplexer_1_zu_4.vhd
│   ├── 08_demultiplexer_1_zu_4_tb.vhd
│   ├── 09_addierer.vhd
│   ├── 09_addierer_tb.vhd
│   ├── 10_ALU.vhd
│   └── 10_ALU_tb.vhd
├── Kombinatorik.xise
└── README.md
```

## Simulation

In ISE: Rechtsklick auf gewünschte Testbench (z.B. `nicht_und_tb`) → Set as Top → Behavioral Simulation starten.
