# Verilog Digital Logic Design

A comprehensive collection of Verilog implementations for digital logic design, covering combinational and sequential circuits.

## 📁 Directory Structure

```
├── assignment_1/          # 4-bit Arithmetic (Adder, Subtractor, Multiplier, Divider, Comparator)
├── assignment_2/          # Advanced Combinational Circuits
├── assignment_3/          # Complex Circuit Designs
├── assignment_4/          # Sequential Logic (Flip-flops, Counters)
├── assignment_5/          # Additional Designs
├── lab1/                 # Basic Logic (XOR, Adders, Comparators, Parity)
├── lab4_extra/           # Extended Sequential Circuits
├── assembly_programs/    # Assembly Language Programs (prog_01.asm - prog_10.asm)
└── Root utilities        # counter.v, d_ff.v, 2_scomplement.v
```

## 🚀 Quick Start

### Installation

**macOS:**
```bash
brew install icarus-verilog gtkwave
```

**Ubuntu/Debian:**
```bash
sudo apt-get install iverilog gtkwave
```

**Windows:** Download from [http://iverilog.icarus.com/](http://iverilog.icarus.com/)

### Run a Simulation

```bash
cd assignment_1
iverilog -o ques1_sim ques1.v ques1_tb.v
vvp ques1_sim
```

### View Waveforms

```bash
vvp ques1_sim -vcd
gtkwave ques1_sim.vcd
```

## 📋 File Organization

Each directory follows a consistent naming convention:
- `quesN.v` - Verilog implementation
- `quesN_tb.v` - Testbench for simulation
- `quesN.vcd` - Waveform output (generated during simulation)

## 🎯 What's Included

### Lab 1 - Fundamentals
- Bitwise XOR operations
- 1-bit full adder/subtractor
- 2-bit comparator
- Parity generators

### Assignments 1-5
- Digital arithmetic circuits
- Combinational logic designs
- Sequential logic implementations
- Various circuit problems

### Assembly Programs
- 10 assembly language programs (prog_01.asm through prog_10.asm)

## 🔧 Tools

- **Iverilog** (Icarus Verilog) - Compilation and simulation
- **GTKWave** - Waveform visualization

## 📝 Notes

- All simulations are functional and tested
- Each testbench provides output verification
- VCD files show signal timing and transitions
- Clean, descriptive module naming throughout
- Ready for educational use and reference

## 📄 License

MIT License - Free to use, modify, and distribute
