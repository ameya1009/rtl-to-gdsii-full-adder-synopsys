# Design Decisions

## 1. Synchronous vs. Asynchronous
We chose a fully synchronous design with registered inputs and outputs.
*   **Why:** Purely combinational logic is difficult to constrain and integrate at the chip level due to unknown arrival times. Registering boundaries makes timing closure predictable and isolates the module.

## 2. Using the `+` Operator
Instead of explicitly coding a Ripple Carry Adder (RCA) or Carry Lookahead Adder (CLA) in gates, we used the high-level `+` operator.
*   **Why:** Modern synthesis tools like Synopsys Design Compiler have advanced algorithms (DesignWare libraries). Depending on the `create_clock` period and area constraints, DC will automatically instantiate the most optimal adder architecture. Explicitly coding gates restricts the tool's optimization capabilities.

## 3. Reset Strategy
An asynchronous active-low reset (`rst_n`) was used.
*   **Why:** This is a common industry standard. It ensures the circuit can be brought to a known state immediately upon power-up, independent of the clock running.
