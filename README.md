# Synchronous FIFO – Verilog

## 📌 Overview
This project implements a parameterized **synchronous FIFO** in Verilog with:
- Full and Empty detection
- Overflow and Underflow flags
- Single clock domain
- Circular buffer using pointer + toggle technique

## ⚙️ Parameters
- DEPTH : FIFO depth (default = 16)
- WIDTH : Data width (default = 8)

## 🧠 Design Highlights
- Uses write and read pointers
- Toggle bits used to differentiate full vs empty condition
- Supports simultaneous read and write
- Synchronous reset

## 🧪 Verification
- Self-checking style testbench
- Reset, write, and read tasks
- Tested using ModelSim

## 🛠 Tools Used
- Verilog HDL
- ModelSim
