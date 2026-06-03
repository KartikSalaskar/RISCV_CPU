# RISC-V RV32I 5-Stage Pipelined Processor

A RISC-V RV32I processor implemented in **SystemVerilog**, featuring a **5-stage pipelined architecture**, pipeline registers, and hazard-management infrastructure. The design was verified using **Verilator** and analyzed using **GTKWave**.

---

## Overview

This project implements a RISC-V RV32I processor and progressively evolves it from a basic datapath into a pipelined processor architecture.

The processor includes:

- Instruction Fetch (IF)
- Instruction Decode (ID)
- Execute (EX)
- Memory Access (MEM)
- Write Back (WB)

Along with:

- IF/ID Pipeline Register
- ID/EX Pipeline Register
- EX/MEM Pipeline Register
- MEM/WB Pipeline Register
- Forwarding Unit
- Hazard Detection Unit
- Pipeline Control Unit
- Flush Unit

The project was developed and verified using SystemVerilog, Verilator, and GTKWave.

---

# Features

### RV32I Processor

Implemented a subset of the RISC-V RV32I ISA including:

- ADD
- SUB
- AND
- OR
- ADDI
- Basic Load/Store Infrastructure

---

### 5-Stage Pipeline

The processor follows a classic 5-stage pipeline:

| Stage | Description |
|---------|---------|
| IF | Instruction Fetch |
| ID | Instruction Decode |
| EX | Execute |
| MEM | Memory Access |
| WB | Write Back |

---

### Pipeline Registers

Implemented dedicated pipeline registers between stages:

- IF/ID Register
- ID/EX Register
- EX/MEM Register
- MEM/WB Register

These registers allow multiple instructions to be processed simultaneously.

---

### Hazard Management Infrastructure

Implemented key components used in modern pipelined processors:

#### Forwarding Unit

Resolves data hazards by forwarding results from later stages.

Example:

```assembly
addi x1, x0, 5
add  x2, x1, x1
```

---

#### Hazard Detection Unit

Detects load-use hazards and requests pipeline stalls.

Example:

```assembly
lw   x1, 0(x0)
add  x2, x1, x3
```

---

#### Pipeline Control Unit

Controls:

- PC updates
- IF/ID updates
- Bubble insertion

during hazard conditions.

---

#### Flush Unit

Handles control hazards by flushing incorrect instructions after a taken branch.

---

# Architecture Overview

![Architecture Overview](docs/architecture_overview.png)

The processor consists of:

- Program Counter
- Instruction Memory
- Decoder
- Register File
- Immediate Generator
- ALU
- Data Memory
- Writeback Logic
- Pipeline Registers
- Hazard Management Units

---

# Detailed Architecture

![Detailed Architecture](docs/architecture_detailed.png)

The datapath includes:

- Instruction Fetch Path
- Decode Logic
- Register File Access
- Immediate Generation
- ALU Execution
- Memory Access
- Writeback Path

Control logic includes:

- Forwarding Unit
- Hazard Detection Unit
- Pipeline Control Unit
- Flush Unit

---

# Pipeline Verification

The processor was verified using:

- SystemVerilog Testbenches
- Verilator Simulation
- GTKWave Waveform Analysis

---

## Example Instruction

```assembly
addi x1, x0, 5
```

Instruction Encoding:

```text
00500093
```

Expected Result:

```text
x1 = 5
```

---

# GTKWave Verification

![Pipeline Waveform](docs/pipeline_waveform.png)

The waveform demonstrates instruction propagation through the pipeline.

Observed propagation:

```text
IF_ID_INSTR     = 00500093
IMM             = 5
ID_EX_IMM       = 5
ALU_RESULT      = 5
EX_MEM_RESULT   = 5
MEM_WB_DATA     = 5
```

This confirms successful movement of instruction data through:

```text
IF → ID → EX → MEM → WB
```

---

# Project Structure

```text
RISCV_CPU/
│
├── rtl/
│   ├── alu.sv
│   ├── decoder.sv
│   ├── register_file.sv
│   ├── imm_gen.sv
│   ├── control_unit.sv
│   ├── dmem.sv
│   ├── if_id_reg.sv
│   ├── id_ex_reg.sv
│   ├── ex_mem_reg.sv
│   ├── mem_wb_reg.sv
│   ├── forwarding_unit.sv
│   ├── hazard_detection_unit.sv
│   ├── pipeline_control.sv
│   ├── flush_unit.sv
│   └── riscv_pipeline_core.sv
│
├── tb/
│   ├── tb_alu.sv
│   ├── tb_decoder.sv
│   ├── tb_register_file.sv
│   ├── tb_control.sv
│   ├── tb_pipeline_core.sv
│   └── ...
│
├── docs/
│   ├── architecture_overview.png
│   ├── architecture_detailed.png
│   └── pipeline_waveform.png
│
└── README.md
```

---

# Tools Used

### RTL Design

- SystemVerilog

### Simulation

- Verilator

### Waveform Analysis

- GTKWave

### Documentation

- Draw.io
- GitHub

---

# Results

Successfully implemented:

- RV32I Processor Datapath
- 5-Stage Pipeline
- Pipeline Registers
- Forwarding Infrastructure
- Hazard Detection Infrastructure
- Stall Control Infrastructure
- Flush Logic Infrastructure
- Verilator Verification Flow
- GTKWave Timing Analysis

---

# Future Improvements

Potential future enhancements include:

- Full Branch Execution Support
- Load/Store Pipeline Integration
- Branch Prediction
- Instruction Cache
- Data Cache
- Performance Verification Framework
- RISC-V Compliance Testing
- CPI and Throughput Analysis

---

# Skills Demonstrated

- Computer Architecture
- RTL Design
- SystemVerilog
- Digital Design
- Processor Design
- Pipeline Design
- Hazard Resolution
- Verification Methodology
- Verilator
- GTKWave

---

# Resume Description

Designed and implemented a RISC-V RV32I processor in SystemVerilog featuring a 5-stage pipelined architecture with IF/ID, ID/EX, EX/MEM, and MEM/WB pipeline registers. Implemented forwarding, hazard detection, pipeline control, and flush mechanisms for handling pipeline hazards. Verified functionality using Verilator simulations and GTKWave waveform analysis.

---

## Author

**Kartik Salaskar**

Electronics & Communication Engineering

Interested in:

- Processor Design
- RTL Design
- Computer Architecture
- Verification
- RISC-V