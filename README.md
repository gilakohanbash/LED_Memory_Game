# Verilog LED Memory Game (EE 354)

This project implements a digital LED-based memory game on an FPGA using Verilog. The user is challenged to repeat increasingly longer sequences of randomly generated LED flashes. The project includes a testbench for simulation, pin constraints for FPGA deployment, and a fully modular design.

> Developed by Gila Kohanbash as part of the coursework for *EE 354: Introduction to Digital Systems Design* at the **University of Southern California**.

---

## Hardware Description

This project is designed for deployment on a FPGA board and includes the following hardware features:

- **LED Array Display** — A random sequence of lights flashes across multiple LEDs. The user must repeat the sequence using input buttons.
- **Button Input Control** — Physical pushbuttons are used for input. The design includes debouncing and state tracking logic.
- **Clock Divider** — Used to slow down the system clock for human-visible LED blinking.
- **Top-Level Schematic** — Clean modular hierarchy connecting logic modules, I/O pins, and global control.

> All hardware mappings are defined in the `.xdc` constraints file and can be adapted for different FPGA boards.

---

## Features

- **Game Logic FSM** — Finite State Machine controls the game flow 
- **Random Pattern Generator** — Uses counters or shift registers to simulate randomness.
- **Simulation Testbench** — A complete testbench (`final_project_tb.v`) demonstrates expected logic behavior.
- **FPGA Deployment** — Designed for Vivado synthesis and implementation.
---

