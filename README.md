# RTL-to-GDSII Reference Flow: Clocked 4-bit Full Adder (Synopsys)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Verilog-2001](https://img.shields.io/badge/HDL-Verilog--2001-blue.svg)](./rtl/full_adder.v)
[![CI](https://img.shields.io/github/actions/workflow/status/ameya1009/rtl-to-gdsii-full-adder-synopsys/ci.yml?branch=main&label=RTL%20%26%20Docs%20CI)](./.github/workflows/ci.yml)
[![EDA Flow](https://img.shields.io/badge/EDA-Synopsys%20Templates-red.svg)](./scripts/dc_run.tcl)

A documented reference repository for an ASIC **RTL-to-GDSII** workflow targeting a **Clocked 4-bit Full Adder** (`full_adder`), pairing synthesizable Verilog-2001 RTL and SDC timing constraints with Synopsys VCS, Design Compiler, IC Compiler II, and PrimeTime template scripts.

> **Repository Scope & Artifact Status:** This repository provides synthesizable RTL ([rtl/full_adder.v](./rtl/full_adder.v)), a directed testbench ([tb/full_adder_tb.v](./tb/full_adder_tb.v)), SDC timing constraints ([constraints/full_adder.sdc](./constraints/full_adder.sdc)), stage-by-stage documentation ([docs/](./docs/ASIC_Flow.md)), and Synopsys command/Tcl templates ([scripts/](./scripts/dc_run.tcl), [simulation/](./simulation/vcs_commands.txt)). Because proprietary Synopsys tools and foundry standard-cell/PDK libraries (`.db`, `.tf`, `.ndm`) are not bundled, tool setup lines in `scripts/*.tcl` are intentionally commented out as placeholders and generated `.rpt`, `.gds`, `.spef`, and `.png` artifacts are not included.

## Project Overview

Full Adders are fundamental building blocks of Arithmetic Logic Units (ALUs) and datapath pipelines. Registering both inputs and outputs around a combinational adder cleanly bounds internal combinational paths between launch and capture flip-flops for predictable Static Timing Analysis (STA) and physical implementation.

## Module Interface (`full_adder`)

Defined in [rtl/full_adder.v](./rtl/full_adder.v):

| Signal | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | `input wire` | 1 | System clock (rising-edge triggered) |
| `rst_n` | `input wire` | 1 | Asynchronous active-low reset |
| `A` | `input wire` | `[3:0]` | 4-bit augend operand (registered into `A_reg`) |
| `B` | `input wire` | `[3:0]` | 4-bit addend operand (registered into `B_reg`) |
| `Cin` | `input wire` | 1 | 1-bit carry input (registered into `Cin_reg`) |
| `Sum` | `output reg` | `[3:0]` | Registered 4-bit sum output |
| `Cout` | `output reg` | 1 | Registered carry-out bit |

- **Datapath & Latency:** Inputs (`A`, `B`, `Cin`) are captured on the first rising edge of `clk` (`A_reg`, `B_reg`, `Cin_reg`), summed combinationally via `assign add_result = A_reg + B_reg + Cin_reg;` (`[4:0]`), and registered into `{Cout, Sum}` on the second rising edge (2-cycle input-to-output latency).

```mermaid
graph TD
    CLK[clk / rst_n] --> RegIn(Input Registers: A_reg, B_reg, Cin_reg)
    A["A [3:0]"] --> RegIn
    B["B [3:0]"] --> RegIn
    Cin[Cin] --> RegIn

    RegIn --> AddLogic{"Combinational Adder (add_result [4:0])"}

    AddLogic -->|"add_result[3:0]"| RegOut("Output Registers: Sum, Cout")
    AddLogic -->|"add_result[4]"| RegOut

    CLK --> RegOut
    RegOut --> OutS["Sum [3:0]"]
    RegOut --> OutC[Cout]
```

## Timing Constraints Summary (`full_adder.sdc`)

Defined in [constraints/full_adder.sdc](./constraints/full_adder.sdc):

| Constraint | Value | Target |
| :--- | :--- | :--- |
| Clock period (`clk`) | `10.0 ns` (100 MHz) | `clk` port |
| Clock uncertainty / transition | `0.2 ns` / `0.1 ns` | `clk` clock |
| Max input delay | `3.0 ns` (`-clock clk`) | `A`, `B`, `Cin` |
| Max output delay | `3.0 ns` (`-clock clk`) | `Sum`, `Cout` |
| Driving cell / Output load | `INVX1` / `0.05 pF` | `A`, `B`, `Cin` / `Sum`, `Cout` |
| Design rule limits | `max_fanout 10`, `max_transition 1.5` | `current_design` |

## Verification & Tooling Notes

- **Directed Testbench ([tb/full_adder_tb.v](./tb/full_adder_tb.v)):** Drives a 10 ns clock (100 MHz), deasserts `rst_n` at `#15`, and checks 3 directed test vectors after 2 clock cycles:
  - `A = 2, B = 3, Cin = 0` -> `Sum = 5, Cout = 0`
  - `A = 15, B = 15, Cin = 1` -> `Sum = 15, Cout = 1`
  - `A = 7, B = 1, Cin = 0` -> `Sum = 8, Cout = 0`
- **Synopsys Verdi FSDB Tasks:** `tb/full_adder_tb.v` invokes `$fsdbDumpfile` and `$fsdbDumpvars` for VCS/Verdi waveform capture (`simulation/vcs_commands.txt` and `simulation/verdi_commands.txt`). Running simulation runtime binaries in open-source simulators such as `vvp` requires Synopsys Verdi PLI or guarding those calls, while syntax compilation runs in GitHub Actions CI ([.github/workflows/ci.yml](./.github/workflows/ci.yml)).

## Repository Structure

```text
rtl-to-gdsii-full-adder-synopsys/
├── .github/workflows/ci.yml    # Automated Verilog-2001 compile, Verilator lint, and link checks
├── rtl/full_adder.v            # Clocked 4-bit Full Adder RTL (Verilog-2001)
├── tb/full_adder_tb.v          # Directed Verilog testbench (VCS/Verdi FSDB hooks)
├── constraints/full_adder.sdc  # 100 MHz SDC timing and I/O constraints
├── scripts/
│   ├── dc_run.tcl              # Design Compiler synthesis template
│   ├── icc2_run.tcl            # IC Compiler II place & route template
│   └── pt_run.tcl              # PrimeTime STA template
├── simulation/
│   ├── vcs_commands.txt        # Reference Synopsys VCS compile/run commands
│   └── verdi_commands.txt      # Reference Verdi waveform debug commands
├── docs/                       # Architecture and ASIC stage guides
├── results/final_summary.md    # Flow summary note (no binary GDSII/SPEF committed)
├── images/README.md            # Expected ICC2 layout screenshot inventory (placeholders only)
├── waveforms/README.md         # Expected simulation waveform inventory (placeholders only)
├── CHANGELOG.md                # Release notes
├── CONTRIBUTING.md             # Contribution guidelines
└── LICENSE                     # MIT License
```

## Documentation Index

- [ASIC Flow Overview](./docs/ASIC_Flow.md) — End-to-end DC, ICC2, and PrimeTime pipeline stages.
- [Architecture](./docs/Architecture.md) — Input/output register stage breakdown and data flow.
- [Design Decisions](./docs/Design_Decisions.md) — Rationale for synchronous framing, `+` inference, and active-low `rst_n`.
- [Physical Design](./docs/Physical_Design.md) — Floorplanning (`0.7` utilization, `1.0` aspect ratio), power mesh, placement, CTS, and routing concepts.
- [Timing Analysis](./docs/Timing_Analysis.md) — Setup/hold equations, PrimeTime parasitics flow, and critical carry path.
- [Lessons Learned](./docs/Lessons_Learned.md) — Key takeaways and planned future enhancements (`WIDTH` parameterization, pipelining, UVM).
- [References](./docs/References.md) — Synopsys user guides and standard digital/STA textbooks.

## Getting Started

1. **Automated Syntax & Link Check:** GitHub Actions runs Icarus Verilog (`iverilog -g2001 -Wall`), Verilator (`--lint-only`), and Markdown link validation on pushes and pull requests via [.github/workflows/ci.yml](./.github/workflows/ci.yml).
2. **Synopsys ASIC Flow:** Review [docs/ASIC_Flow.md](./docs/ASIC_Flow.md), uncomment and configure your target foundry `.db`/`.tf`/`.ndm` library paths inside [scripts/dc_run.tcl](./scripts/dc_run.tcl), [scripts/icc2_run.tcl](./scripts/icc2_run.tcl), and [scripts/pt_run.tcl](./scripts/pt_run.tcl), create a `reports/` directory for tool logs, and run the scripts from `scripts/` inside your Synopsys environment.

## License

Licensed under the MIT License — see [LICENSE](./LICENSE).
