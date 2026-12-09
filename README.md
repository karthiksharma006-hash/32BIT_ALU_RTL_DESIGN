# 32-Bit ALU & Integrated Datapath Design

A modular 32-bit digital datapath implemented using Verilog HDL, featuring an Arithmetic Logic Unit (ALU), Register File, and integrated Datapath.

The project follows an RTL design and verification workflow using open-source EDA tools.

## 1. Project Overview

This project implements a modular 32-bit ALU-based datapath.

The design is divided into three major RTL modules:

- 32-bit Arithmetic Logic Unit
- Register File
- Integrated Datapath

## 2. ALU Features

- 32-bit input and output datapath
- 10 arithmetic and logical operations
- Zero flag generation
- Signed comparison
- Logical and arithmetic shifting

### Supported ALU Operations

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

## 3. Design Modules

### ALU
Performs arithmetic, logical, comparison, and shift operations.

### Register File
Provides the register storage functionality used by the datapath.

### Integrated Datapath
Connects the ALU and Register File into a combined RTL design.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| Verilog HDL | RTL development |
| VS Code | Code editing |
| Icarus Verilog | Simulation |
| GTKWave | Waveform analysis |
| Yosys | Logic synthesis |
| Verilator | RTL linting |
| Git & GitHub | Version control |

## 5. Project Directory Structure

```text
32BIT_ALU_RTL_DESIGN/
│
├── rtl/
│   ├── alu.v
│   ├── register_file.v
│   └── datapath.v
│
├── testbench/
│   ├── datapath_tb.v
│   ├── datapath_advanced_tb.v
│   ├── register_file_tb.v
│   ├── register_file_advanced_tb.v
│   └── alu_tb.v
│
├── simulation/
│
├── synthesis/
│   └── datapath_synthesized.v
│
├── docs/
│   ├── lint_results.txt
│   └── synthesis_results.txt
│
├── .gitignore
└── README.md
```

## 6. Verification Summary

| Verification | Result |
|---|---|
| ALU directed tests | 14 passed |
| ALU randomized tests | 200 passed |
| Register File basic tests | 5 passed |
| Register File advanced tests | 34 passed |
| Datapath basic tests | 4 passed |
| Datapath advanced tests | 10 passed |
| Verilator lint | 0 warnings |

**Overall:** All listed verification tests passed.

Advanced datapath simulation results: [View Results](docs/datapath_advanced_results.txt)

## 7. Synthesis Results

Tool: Yosys

Top module: `datapath`

| Generic Cell Type | Count |
|---|---:|
| AND | 3,825 |
| MUX | 285 |
| NOT | 1,728 |
| OR | 1,424 |
| XOR | 40 |
| **Total** | **7,302** |

These are generic synthesis cell counts, not final FPGA resource utilization or ASIC physical area.

## 8. Lint Results

Tool: Verilator 5.055

- Top module: datapath
- Lint status: Passed
- Warnings: 0
- Errors: 0

## 9. Future Improvements

- Add a dedicated control unit.
- Develop a complete processor datapath.
- Explore FPGA implementation.
- Perform timing analysis.
- Explore power and area optimization.

## 10. Author

Karthik Nanda Gopal Uppaluru

ECE Student | RTL Design & VLSI Enthusiast
## Integrated Datapath Architecture

The following diagram illustrates the connection between the Register File, ALU, and Write-back Multiplexer.

![Integrated Datapath Architecture](docs/DATAPATH_Architecture.png)