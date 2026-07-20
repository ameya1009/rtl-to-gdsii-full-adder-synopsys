# ASIC Design Flow

This project demonstrates a standard ASIC flow using industry-standard Synopsys tools.

## The Flow

```mermaid
flowchart TD
    Spec[1. Specification] --> RTL[2. RTL Coding]
    RTL --> TB[3. Testbench & Simulation]
    TB --> SYN[4. Logic Synthesis DC]
    
    SYN --> FP[5. Floorplanning ICC2]
    FP --> Place[6. Placement]
    Place --> CTS[7. Clock Tree Synthesis]
    CTS --> Route[8. Routing]
    
    Route --> STA[9. Static Timing Analysis PT]
    STA --> GDS[10. GDSII Export]
```

## 1. Logic Synthesis (Design Compiler)
*   **Goal:** Convert Verilog RTL into a technology-mapped gate-level netlist.
*   **Key Constraints:** Clock definition, input/output delays, drive strengths, and loads.
*   **Outputs:** `.ddc` database, synthesized netlist (`.v`), and updated constraints (`.sdc`).

## 2. Physical Design (IC Compiler II)
*   **Floorplanning:** Defining the die area, core area, and I/O pin placement.
*   **Power Planning:** Creating VDD/VSS rings, stripes, and standard cell rails.
*   **Placement:** Placing standard cells optimally to minimize wirelength and congestion.
*   **Clock Tree Synthesis (CTS):** Building a balanced clock distribution network to minimize skew and insertion delay.
*   **Routing:** Connecting all cells using available metal layers while avoiding Design Rule Check (DRC) violations.

## 3. Static Timing Analysis (PrimeTime)
*   **Goal:** Exhaustively check all timing paths for Setup and Hold violations.
*   **Signoff:** Ensures the chip will operate reliably at the target frequency under all Process, Voltage, and Temperature (PVT) corners.
