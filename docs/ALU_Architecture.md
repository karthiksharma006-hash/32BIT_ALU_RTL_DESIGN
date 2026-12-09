
# 32-Bit ALU Architecture

## 1. Overview

The Arithmetic Logic Unit (ALU) is a combinational digital circuit that performs arithmetic and logical operations on two 32-bit input operands.

## 2. Architecture Diagram

```text
       A[31:0]          B[31:0]
           \              /
            \            /
          +------------------+
          |                  |
          |    32-BIT ALU    |
          |                  |
Control ->| Operation Select |
[3:0]     |                  |
          +------------------+
                   |
             +-----+-----+
             |           |
        Result[31:0]  Zero Flag
```

## 3. Input Signals

| Signal | Width | Description |
|---|---:|---|
| A | 32 bits | First operand |
| B | 32 bits | Second operand |
| alu_control | 4 bits | Selects the ALU operation |

## 4. Output Signals

| Signal | Width | Description |
|---|---:|---|
| result | 32 bits | Operation output |
| zero | 1 bit | High when result is zero |

## 5. Supported Operations

| Control | Operation |
|---|---|
| 0000 | Addition |
| 0001 | Subtraction |
| 0010 | AND |
| 0011 | OR |
| 0100 | XOR |
| 0101 | NOR |
| 0110 | Signed Set Less Than |
| 0111 | Logical Left Shift |
| 1000 | Logical Right Shift |
| 1001 | Arithmetic Right Shift |

## 6. Working Principle

1. Two 32-bit operands are supplied to the ALU.
2. The 4-bit control signal selects the required operation.
3. The ALU performs the selected operation.
4. The 32-bit result is generated.
5. The zero flag becomes HIGH when the result equals zero.

## 7. Design Characteristics

- 32-bit datapath
- 10 supported operations
- Combinational logic design
- No clock input
- Verilog HDL implementation
- Verified using Icarus Verilog
- Synthesized using Yosys

## Architecture

Detailed ALU architecture, input/output signals, and operation mapping:

[View ALU Architecture](docs/ALU_Architecture.md)