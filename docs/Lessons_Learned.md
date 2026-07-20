# Lessons Learned

## 1. Timing Closure
Registering inputs and outputs drastically simplifies timing closure. By establishing clear timing startpoints and endpoints within the module, the combinational logic is perfectly bounded by the clock period.

## 2. Tool Optimization
Relying on Design Compiler's `compile_ultra` allows the tool to use DesignWare components for the `+` operator. This yields a much better Area/Timing trade-off than trying to manually code a Carry Lookahead Adder at the gate level in Verilog.

## 3. Clock Synchronization
While this design operates in a single clock domain, it's a good foundation for understanding how critical the clock edge is. Managing clock uncertainty and transition times in the SDC is vital for realistic synthesis.

## Future Improvements
*   **Parameterized Width:** Convert the 4-bit adder into a parameterized `# (parameter WIDTH=32)` adder.
*   **Pipeline Architecture:** Insert intermediate registers for high-frequency operation (e.g., break a 32-bit addition into 4 pipeline stages).
*   **SystemVerilog & UVM:** Upgrade the simple Verilog testbench to a robust UVM verification environment with random stimulus and coverage metrics.
