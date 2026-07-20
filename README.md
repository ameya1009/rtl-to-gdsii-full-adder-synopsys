# RTL-to-GDSII Implementation of Clocked 4-bit Full Adder

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Design](https://img.shields.io/badge/Design-RTL_to_GDSII-blue.svg)]()
[![EDA](https://img.shields.io/badge/EDA-Synopsys-red.svg)]()

## Project Overview

This repository demonstrates a complete, production-quality ASIC design flow—from Register Transfer Level (RTL) through to the physical layout (GDSII)—for a **Clocked 4-bit Full Adder**. 

### What problem this solves
Full Adders are the fundamental building blocks of Arithmetic Logic Units (ALUs) and digital processors. Understanding the flow from a basic behavioral RTL model to a fully synthesized and physically routed chip is crucial for any ASIC engineer. This project provides a transparent, simple, and clean reference for that entire process.

### Why ASIC implementation matters
While FPGA prototyping is sufficient for logic verification, real-world semiconductor products require rigorous physical implementation (ASIC flow). This flow tackles optimization for **Power, Performance, and Area (PPA)**, accounting for setup/hold timing closures, clock tree synthesis, routing congestion, and manufacturing design rules.

## Architecture

The design features a synchronous 4-bit adder with registered inputs and outputs to ensure stable timing paths.

```mermaid
graph TD
    CLK[Clock] --> RegIn(Input Registers)
    A[Input A] --> RegIn
    B[Input B] --> RegIn
    Cin[Carry In] --> RegIn
    
    RegIn --> AddLogic{4-bit Combinational Adder}
    
    AddLogic --> Sum(Sum)
    AddLogic --> Cout(Carry Out)
    
    Sum --> RegOut(Output Registers)
    Cout --> RegOut
    
    CLK --> RegOut
    RegOut --> OutS[Output Sum]
    RegOut --> OutC[Output Carry Out]
```

## Features

*   **RTL Design:** Clean, easily understandable Verilog. Synchronous design with clocked inputs and registered outputs.
*   **Verification:** Robust testbench with corner-case testing using Synopsys VCS.
*   **Synthesis (Design Compiler):** Technology mapping and optimization for area, power, and timing.
*   **Physical Design (IC Compiler II):** Floorplanning, Power Planning, Placement, Clock Tree Synthesis (CTS), and Routing.
*   **Static Timing Analysis (PrimeTime):** Thorough analysis of setup/hold slacks and critical paths.

## Repository Structure

For detailed explanations of each stage, please refer to the `docs/` directory.

*   `rtl/`: Contains the Verilog source code.
*   `tb/`: Contains the verification testbench.
*   `constraints/`: Synopsys Design Constraints (SDC) for timing setup.
*   `scripts/`: Automation TCL scripts for Synthesis (DC), Physical Design (ICC2), and STA (PT).
*   `docs/`: Extensive documentation covering Architecture, ASIC Flow, Physical Design, and more.
*   `reports/` & `images/`: Placeholders for generated tool reports and visual assets.

## Getting Started

Please see [docs/ASIC_Flow.md](./docs/ASIC_Flow.md) for a comprehensive guide on running the Synopsys toolchain using the provided scripts.
