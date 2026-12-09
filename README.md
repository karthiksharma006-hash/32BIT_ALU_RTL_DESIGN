
# 32-Bit ALU RTL Design

## Project Overview
A 32-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL.

The ALU performs arithmetic, logical, comparison, and shift operations. The design is verified using a self-checking Verilog testbench and synthesized using Yosys.

## Features
- 32-bit input and output datapath
- 10 ALU operations
- Zero flag generation
- Combinational RTL design
- Self-checking testbench with 14 test cases
- Simulation using Icarus Verilog
- Synthesis using Yosys

## ALU Operations

| Control | Operation |
|---|---|
| 0000 | ADD |
| 0001 | SUB |
| 0010 | AND |
| 0011 | OR |
| 0100 | XOR |
| 0101 | NOR |
| 0110 | Signed SLT |
| 0111 | Shift Left Logical |
| 1000 | Shift Right Logical |
| 1001 | Shift Right Arithmetic |

## Project Structure

```text
32BIT_ALU_RTL_DESIGN/
├── rtl/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── simulation/
├── synthesis/
│   └── alu_synthesized.v
├── docs/
└── README.md
```

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- Visual Studio Code

## Verification Results
- Total test cases: 14
- Passed: 14
- Failed: 0

## Synthesis Results
- Generic cells: 23
- Public wires: 5
- Public wire bits: 101
- Yosys structural check: 0 problems reported

These are generic Yosys synthesis statistics, not final ASIC or FPGA implementation results.

## Future Improvements
- Integrate the ALU into a register-file datapath
- Develop a control unit
- Build a complete 32-bit RISC-V processor
- Perform FPGA implementation and timing analysis

## Author
ECE Student | RTL Design and VLSI Enthusiast

## Simulation Waveform

The waveform below shows the ALU inputs, control signals, output result, and zero flag during simulation.

![ALU Waveform](docs/ALU_Waveform.png)

## Post-Synthesis Verification

The Yosys-generated synthesized netlist was
independently simulated using Icarus Verilog.

- Total test cases: 14
- Passed: 14
- Failed: 0
- Result: ALL TESTS PASSED

The synthesized netlist maintains the expected
functional behavior across all test cases.

## Architecture

Detailed ALU architecture, input/output signals, and operation mapping:

[View ALU Architecture](docs/ALU_Architecture.md)

## Tools & Technologies

- Verilog HDL
- Icarus Verilog – Simulation
- GTKWave – Waveform Analysis
- Verilator – RTL Linting
- Yosys – Logic Synthesis
- Git & GitHub – Version Control

## Project Structure

- `rtl/` – ALU RTL source code
- `testbench/` – Directed and randomized testbenches
- `simulation/` – Simulation files
- `synthesis/` – Synthesized netlist and reports
- `docs/` – Architecture and verification documentation

## Verification Summary

- Directed tests: 14 passed
- Randomized tests: 200 passed
- Functional coverage: All 10 operations exercised
- Lint: Passed
- Synthesis: Successful
- Post-synthesis simulation: 14 passed