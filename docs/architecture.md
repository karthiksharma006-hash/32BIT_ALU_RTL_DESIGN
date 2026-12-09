# Integrated Datapath Architecture

## 1. Project Overview

This project integrates three main components:

1. 32-bit ALU
2. Register File
3. Write-back Multiplexer

## 2. Architecture

### Register File
- Stores data in registers.
- Reads two 32-bit operands.
- Receives data to write into a selected register.

### ALU
- Takes two 32-bit operands.
- Performs arithmetic and logical operations.
- Produces a 32-bit result and zero flag.

### Write-back Multiplexer
- Selects between ALU result and external input data.
- Sends selected data back to the Register File.

## 3. Data Flow

1. Register File provides two operands.
2. ALU processes the operands.
3. Write-back MUX selects the data source.
4. Selected data returns to the Register File.

## 4. RTL Module Hierarchy

datapath
├── register_file (RF)
└── alu (ALU)

## 5. Important Control Signals

| Signal | Width |
|---|---:|
| clk | 1 bit |
| reset | 1 bit |
| write_enable | 1 bit |
| read_address_1 | 5 bits |
| read_address_2 | 5 bits |
| write_address | 5 bits |
| external_write_data | 32 bits |
| writeback_select | 1 bit |
| alu_control | 4 bits |

## 6. Output Signals

| Signal | Width |
|---|---:|
| alu_result | 32 bits |
| zero | 1 bit |