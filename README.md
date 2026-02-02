# Computer Architecture Course - Spring 2025

This repository contains the assignments and projects for the Computer Architecture course, Spring 2025 semester at University of Tehran. The projects are implemented in Verilog and cover fundamental computer architecture concepts including FSM design, RISC-V processor implementation, and stack-based architecture.

## 📚 Course Content

### CA1: Intelligent Rat Maze Solver
An FSM-based (Finite State Machine) intelligent rat that navigates through a maze to find the exit. 

**Key Components:**
- `intelligent_rat.v` - Main FSM logic for the rat's decision-making
- `controller.v` - Control unit managing the rat's state transitions
- `datapath.v` - Data processing and path tracking
- `maze_memory.v` - Memory module storing maze configuration
- `maze.txt` - Sample maze layout
- `top_module.v` - Integration of controller and datapath
- Test benches:  `rat_tb.v`, `data_tb.v`, `top_tb.v`

**Features:**
- Autonomous maze navigation
- Path finding algorithm implementation
- State machine-based decision making

---

### CA2: Single-Cycle RISC-V Processor
A single-cycle implementation of a RISC-V processor supporting basic instruction types (R-type, I-type, S-type, B-type).

**Key Components:**
- `RISCV. v` - Top-level RISC-V processor module
- `controller.v` - Control unit for instruction decode and control signals
- `datapath.v` - Data path including ALU, register file, and PC
- `ALU.v` - Arithmetic Logic Unit
- `reg_file_unit.v` - 32-register register file
- `instr_mem_unit.v` - Instruction memory
- `data_mem_unit.v` - Data memory
- `extend.v` - Immediate value sign extension
- `instructions.s` / `instructions.txt` - Assembly and machine code
- `data.txt` - Initial data memory values

**Utility Modules:**
- `mux2to1.v`, `mux4to1.v` - Multiplexers for data selection
- `adder.v` - PC incrementer
- `register.v` - Generic register module

**Supported Instructions:**
- R-type:  ADD, SUB, AND, OR, SLT
- I-type:  ADDI, LW, JALR
- S-type: SW
- B-type: BEQ, BNE, BLT
- J-type: JAL

---

### CA3: Stack-Based Processor
Implementation of a stack-based processor architecture with push, pop, and arithmetic operations.

**Key Components:**
- `processor. v` - Top-level processor module
- `controller.v` - Control unit for stack operations
- `datapath.v` - Data path with stack integration
- `stack.v` - Stack memory implementation
- `alu.v` - ALU for arithmetic operations
- `memory.v` - Main memory module
- `mem_data.txt` - Initial memory values
- `assembly.s` - Assembly code for stack operations
- `processor_tb.v` - Testbench
- `CA3_810102410_220702049.jpg` - Architecture diagram

**Features:**
- Stack push/pop operations
- Arithmetic operations on stack elements
- Memory load/store instructions

---

### CA4: RISC-V Processor (Advanced)
A more advanced RISC-V processor implementation (referenced as submodule).

**Note:** This assignment is linked to a separate repository:  [RISC-V-Processor](https://github.com/aliborzoo1274/RISC-V-Processor)

---

## 🛠️ Tools and Requirements

- **HDL:** Verilog
- **Simulation:** ModelSim, Icarus Verilog, or any Verilog simulator
- **IDE:** Any text editor or Verilog-compatible IDE

## 🚀 Getting Started

### Clone the Repository
```bash
git clone --recurse-submodules https://github.com/aliborzoo1274/Computer-Architecture-Course-Spring-2025.git
cd Computer-Architecture-Course-Spring-2025
```

### Running Simulations

#### For CA1 (Intelligent Rat):
```bash
cd CA1
# Compile and run with your Verilog simulator
iverilog -o rat_sim top_module.v controler.v datapath.v maze_memory.v intelligent_rat.v top_tb.v
vvp rat_sim
```

#### For CA2 (RISC-V Single-Cycle):
```bash
cd CA2
# Compile all modules
iverilog -o riscv_sim RISCV.v controller.v datapath.v ALU.v reg_file_unit.v instr_mem_unit.v data_mem_unit.v extend. v mux2to1.v mux4to1.v adder.v register.v RISCV_TB.v
vvp riscv_sim
```

#### For CA3 (Stack Processor):
```bash
cd CA3
# Compile stack processor
iverilog -o processor_sim processor.v controller.v datapath.v stack.v alu.v memory.v register.v mux2to1.v processor_tb.v
vvp processor_sim
```

## 📖 Assignment PDFs

Each assignment directory contains a PDF file (`CA#0X.pdf`) with detailed specifications, requirements, and grading rubrics.

## 📂 Repository Structure

```
Computer-Architecture-Course-Spring-2025/
├── CA1/                  # Intelligent Rat FSM
│   ├── *. v              # Verilog source files
│   ├── maze. txt         # Maze configuration
│   └── CA#01.pdf        # Assignment specification
├── CA2/                  # Single-Cycle RISC-V
│   ├── *.v              # Verilog source files
│   ├── *. txt            # Memory initialization
│   ├── instructions.s   # Assembly code
│   └── CA#02.pdf        # Assignment specification
├── CA3/                  # Stack-Based Processor
│   ├── *.v              # Verilog source files
│   ├── mem_data.txt     # Memory initialization
│   ├── assembly.s       # Assembly code
│   ├── CA#03.pdf        # Assignment specification
│   └── CA3_810102410_220702049.jpg  # Architecture diagram
└── CA4/                  # Advanced RISC-V (submodule)
```

## 👨‍💻 Author

**Ali Borzoozadeh** ([aliborzoo1274](https://github.com/aliborzoo1274))