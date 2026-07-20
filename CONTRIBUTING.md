# Contributing to RTL-to-GDSII-FullAdder

We welcome contributions! Please follow these guidelines when contributing to the project.

## Code Style
* Keep RTL code simple and readable. Avoid unnecessary complexities.
* Follow standard naming conventions (e.g., `clk`, `rst_n` for active-low reset).
* Document significant design decisions in `docs/Design_Decisions.md`.

## Pull Request Process
1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/your-feature`).
3. Ensure your RTL simulates correctly with the provided testbench.
4. If applicable, run through the Synthesis step to check for combinational loops or latch inferences.
5. Submit a PR describing your changes.

## Bug Reports
Use the issue tracker to report bugs. Please include the tool version (e.g., VCS 2022.06) and the specific error log snippet.
