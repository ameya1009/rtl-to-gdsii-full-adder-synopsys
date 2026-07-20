# Physical Design

Physical Design is the process of converting a synthesized gate-level netlist into a geometric representation (GDSII) that can be manufactured at a foundry.

## 1. Floorplanning
*   **Core Utilization:** Set to 0.7 (70%). This means 70% of the core area is occupied by standard cells, leaving 30% for routing and buffer insertion during CTS and timing optimization.
*   **Aspect Ratio:** Set to 1.0 (Square die).

## 2. Power Planning
A robust power delivery network is crucial to prevent voltage drop (IR Drop) and electromigration (EM).
*   We create horizontal and vertical metal stripes for VDD and VSS.
*   Standard cell rails are connected to this mesh.

## 3. Placement
*   Cells are placed legally (non-overlapping) in standard cell rows.
*   The placement engine optimizes for wirelength and setup timing.

## 4. Clock Tree Synthesis (CTS)
*   Before CTS, the clock is considered "ideal" (zero delay).
*   During CTS, buffers/inverters are inserted to create a balanced tree, minimizing **Clock Skew** (difference in clock arrival time between flops) and controlling **Insertion Delay**.

## 5. Routing
*   **Global Routing:** Assigns nets to general routing regions.
*   **Detailed Routing:** Assigns exact metal tracks and vias.
*   **Optimization:** Fixes DRC violations (shorts, spacing) and performs final timing optimization.
