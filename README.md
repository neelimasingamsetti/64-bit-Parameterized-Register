# Calc_64 – Parameterized 64-Bit Calculator in Verilog HDL

## Overview

Calc_64 is a parameterized 64-bit calculator designed and implemented using Verilog HDL. The design supports a wide range of arithmetic, logical, and shift operations while providing status flags for result validation and error detection.

The project demonstrates RTL design concepts, combinational and sequential logic implementation, arithmetic unit design, and verification using a dedicated testbench.

---

## Key Features

- Parameterized architecture (default width = 64 bits)
- Synchronous operation with clock and reset
- Arithmetic operations:
  - Addition
  - Subtraction
  - Multiplication
  - Division
  - Modulus
- Logical operations:
  - AND
  - OR
  - XOR
  - NAND
  - NOR
  - XNOR
- Shift operations:
  - Logical Left Shift
  - Logical Right Shift
- Status flag generation
- Division-by-zero detection

---

## Design Specifications

| Parameter | Value |
|------------|--------|
| Data Width | 64-bit (default) |
| Language | Verilog HDL |
| Design Style | RTL |
| Reset Type | Active-High Reset |
| Clocked Design | Yes |

---

## Module Interface

```verilog
module calculator #(parameter WIDTH = 64)(
    input  [WIDTH-1:0] opA,
    input  [WIDTH-1:0] opB,
    input  [4:0]       sel,
    input              clk,
    input              rst,
    output reg [WIDTH-1:0] y,
    output reg carry,
    output reg zero,
    output reg overflow,
    output reg div_by_zero
);
```

---

## Operation Mapping

| Select Value | Operation |
|-------------|------------|
| 5'd0 | Addition |
| 5'd1 | Subtraction |
| 5'd2 | Multiplication |
| 5'd3 | Division |
| 5'd4 | Modulus |
| 5'd5 | AND |
| 5'd6 | OR |
| 5'd7 | XOR |
| 5'd8 | Left Shift |
| 5'd9 | Right Shift |
| 5'd10 | NAND |
| 5'd11 | NOR |
| 5'd12 | XNOR |

---

## Status Flags

### Carry Flag
Indicates carry generation during addition and borrow condition during subtraction.

### Zero Flag
Asserted when the output result equals zero.

### Overflow Flag
Detects signed arithmetic overflow during addition and subtraction operations.

### Division-by-Zero Flag
Asserted whenever division or modulus operations are attempted with a divisor value of zero.

---

## Verification

The design was verified using a dedicated Verilog testbench covering:

- Arithmetic operations
- Logical operations
- Shift operations
- Overflow conditions
- Carry generation
- Division-by-zero scenarios
- Reset functionality

---

## Project Files

```
Calc_64/
│
├── calc_64.v
├── Calc_64tb.v
├── Calc_64 Waveform.v.png
├── Calc_64 WF Questa.png
├── Calc_64 Schematic.v.png
└── Calc_64 Elaborated.v.png
```

---

## Simulation and Synthesis Tools

- Xilinx Vivado
- Questa Sim
- Verilog HDL

---

## Learning Outcomes

Through this project, the following concepts were implemented and validated:

- RTL Design Methodology
- Parameterized Hardware Design
- Sequential Logic Design
- Arithmetic Logic Unit Concepts
- Status Flag Generation
- Functional Verification
- Simulation and Debugging

---

## Author

**Singamsetti Neelima**  
B.Tech – Electronics Engineering (VLSI Design & Technology)  
SRK Institute of Technology
