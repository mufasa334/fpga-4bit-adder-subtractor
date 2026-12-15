# 4-Bit Ripple-Carry Adder / Subtractor (VHDL · Spartan-6 FPGA)

Hierarchical RTL design and hardware implementation of a 4-bit two's-complement adder/subtractor written in **VHDL**, synthesized in **Xilinx ISE 14.7**, and deployed onto a **Digilent Nexys 3 (Spartan-6 `xc6slx16-3csg324`)** FPGA development board.

---

## Architecture & RTL Hierarchy

```text
addsub_top (Top-Level Board Wrapper & I/O Mapping)
 └── addsub4 (4-Bit Structural Adder/Subtractor)
      ├── FA0: FullAdder_G20 (Bit 0 — LSB)
      ├── FA1: FullAdder_G20 (Bit 1)
      ├── FA2: FullAdder_G20 (Bit 2)
      └── FA3: FullAdder_G20 (Bit 3 — MSB & Carry-Out C4)
