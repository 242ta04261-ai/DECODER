# 2-to-4 Decoder in Verilog

## Description
This project implements a 2-to-4 decoder with an enable input.

### Truth Table

| Enable | Input | Output |
|---------|-------|--------|
| 0 | XX | 0000 |
| 1 | 00 | 0001 |
| 1 | 01 | 0010 |
| 1 | 10 | 0100 |
| 1 | 11 | 1000 |

## Simulation

Compile:

```bash
iverilog -o decoder_tb src/decoder_2to4.v tb/decoder_2to4_tb.v
```

Run:

```bash
vvp decoder_tb
```

Generate waveform:

```bash
iverilog -o decoder_tb src/decoder_2to4.v tb/decoder_2to4_tb.v
vvp decoder_tb
gtkwave dump.vcd
```

## Tools
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
