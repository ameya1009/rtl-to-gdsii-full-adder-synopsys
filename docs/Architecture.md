# Architecture: Clocked 4-bit Full Adder

## Overview

The architecture is built around a standard 4-bit combinational adder, bracketed by input and output registers. This synchronous design style ensures that the combinatorial logic has a full clock cycle to settle, preventing glitches from propagating and providing stable Setup/Hold timing paths for Static Timing Analysis (STA).

## Data Flow

```mermaid
flowchart TD
    subgraph Input Stage
    A[Input A 4-bit] --> RegA(Register A)
    B[Input B 4-bit] --> RegB(Register B)
    Cin[Input Cin 1-bit] --> RegCin(Register Cin)
    end
    
    subgraph Combinational Stage
    RegA --> Add{Adder Logic}
    RegB --> Add
    RegCin --> Add
    end
    
    subgraph Output Stage
    Add -- Sum 4-bit --> RegSum(Register Sum)
    Add -- Cout 1-bit --> RegCout(Register Cout)
    RegSum --> OutSum[Output Sum]
    RegCout --> OutCout[Output Cout]
    end
    
    CLK((CLK)) --> RegA
    CLK --> RegB
    CLK --> RegCin
    CLK --> RegSum
    CLK --> RegCout
```

## Input Registers
Inputs `A`, `B`, and `Cin` are registered on the positive edge of `CLK`. This creates a timing startpoint (launch flop).

## Combinational Logic
The addition `A + B + Cin` is resolved combinationally. During Synthesis, Design Compiler is allowed to choose the most optimal adder architecture (e.g., Ripple Carry, Carry Lookahead) based on the timing constraints (`full_adder.sdc`).

## Output Registers
The outputs `Sum` and `Cout` are registered on the positive edge of `CLK`, creating a timing endpoint (capture flop). This bounds the combinational path between two registers, isolating the module from unpredictable external delays.
