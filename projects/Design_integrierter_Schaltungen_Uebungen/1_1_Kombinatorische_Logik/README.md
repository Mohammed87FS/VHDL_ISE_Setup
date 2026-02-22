# 1.1 Kombinatorische Logik – DiS 1 Übungen

## Variante A: Alle VHDL-Dateien in src/

Alle VHDL-Quelldateien liegen zentral im Ordner `src/`:

```
1_1_Kombinatorische_Logik/
├── src/
│   ├── my_components.vhd         ← Package mit allen Komponentendeklarationen
│   ├── nicht_und.vhd             ← 1.1.1 NAND-Gatter
│   ├── nicht_und_tb.vhd
│   ├── decoder_1_aus_4.vhd       ← 1.1.2 1-aus-4 Decoder
│   ├── decoder_1_aus_4_tb.vhd
│   ├── encoder_dezimal_zu_binaer.vhd
│   ├── encoder_dezimal_zu_binaer_tb.vhd
│   ├── encoder_binaer_zu_dezimal.vhd
│   ├── encoder_binaer_zu_dezimal_tb.vhd
│   ├── encoder_gray_to_binary.vhd
│   ├── encoder_gray_to_binary_tb.vhd
│   ├── encoder_binary_to_gray.vhd
│   ├── encoder_binary_to_gray_tb.vhd
│   ├── multiplexer_1_aus_8.vhd
│   ├── multiplexer_1_aus_8_tb.vhd
│   ├── demultiplexer_1_zu_4.vhd
│   ├── demultiplexer_1_zu_4_tb.vhd
│   ├── addierer.vhd
│   ├── addierer_tb.vhd
│   ├── ALU.vhd
│   └── ALU_tb.vhd
├── Kombinatorik.xise
└── README.md
```

## Simulation

In ISE: Rechtsklick auf gewünschte Testbench (z.B. `nicht_und_tb`) → Set as Top → Behavioral Simulation starten.
