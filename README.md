# Quantum-Inspired 3-Bit Reversible ALU

A reversible-computing-inspired 3-bit logic unit built for Tiny Tapeout.

## What it does

Takes two 2-bit inputs A and B, and performs one of four operations selected by a 2-bit opcode.

| OP1 | OP0 | Operation | Description |
|-----|-----|-----------|-------------|
| 0   | 0   | PASS      | Output = A |
| 0   | 1   | INVERT    | Output = NOT A |
| 1   | 0   | XOR       | Output = A XOR B |
| 1   | 1   | SWAP      | Output = B, Flag = 1 |

## Inputs

| Pin | Name | Description |
|-----|------|-------------|
| ui[0] | A0 | Bit 0 of input A |
| ui[1] | A1 | Bit 1 of input A |
| ui[2] | B0 | Bit 0 of input B |
| ui[3] | B1 | Bit 1 of input B |
| ui[4] | OP0 | Opcode bit 0 |
| ui[5] | OP1 | Opcode bit 1 |

## Outputs

| Pin | Name | Description |
|-----|------|-------------|
| uo[0] | Y0 | Result bit 0 |
| uo[1] | Y1 | Result bit 1 |
| uo[2] | Y2 | Result bit 2 |
| uo[3] | Flag | Active during SWAP operation |

## Test Cases

| A | B | OP | Expected Output |
|---|---|----|-----------------|
| 10 | 00 | 00 | 010 (pass A) |
| 10 | 00 | 01 | 001 (invert A) |
| 11 | 01 | 10 | 010 (XOR) |
| 00 | 01 | 11 | 001 (swap, flag=1) |

## How to test

Use the DIP switches in Wokwi:
- Switch 1 = A0
- Switch 2 = A1
- Switch 3 = B0
- Switch 4 = B1
- Switch 5 = OP0
- Switch 6 = OP1

## Design notes

This is a purely combinational design with no clocked logic. It is inspired by reversible computing principles where each operation can be traced back to its inputs, supporting compact and information-preserving logic transformations.

## Author

Shahad Rikas — Khalifa University, Student ID: 100068833
