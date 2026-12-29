# UART link with SECDED error correction

A serial link that corrects single-bit errors and detects double-bit errors.
Work in progress, by Elad Asbag and Yossi Brim.

| Block | Status |
|---|---|
| Parity generator | not started |
| Hamming(7,4) encoder and decoder | not started |
| SECDED (8 bits) | not started |
| UART TX and RX | not started |
| Async FIFO | not started |

## Run the tests

Needs Python 3 and [GHDL](https://github.com/ghdl/ghdl).

    python run.py

## Layout

- `rtl/` design
- `tb/` self-checking testbenches, one `tb_<name>.vhd` per block
- `docs/` diagrams and the session log
