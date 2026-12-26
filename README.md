# Task 02: Write Verilog (Simulated Digital Controller)

## Module
`controller.v` is a small synthesizable combinational module.

| Port | Direction | Meaning |
|---|---|---|
| reset | input | active-high, highest priority |
| enable | input | active-high |
| input_a, input_b | input | data inputs |
| out | output | 1 only when reset=0 and enable=input_a=input_b=1 |

## Decisions and assumptions
- Continues from the Task 1 logic: `out = ~reset & enable & input_a & input_b`.
- Written as `always @(*)` with `if/else` so that reset priority is easy to read. Every path assigns `out`, so no latch is needed.
- No clock: the supplied data has no clock or previous-state field.
- Missing inputs are not replaced; they are simulated as `x`.

## Run
Tools: Icarus Verilog (simulation), Yosys (synthesis check).
```
iverilog -Wall -o sim controller.v tb_controller.v
vvp sim
yosys -p "read_verilog controller.v; synth -top controller; check -assert; stat"
```

## Workflow
practice-data.csv (input) -> controller.v -> tb_controller.v -> simulation.log, validation-results.csv, waveform.vcd

## Results
- 16/16 input combinations passed (`simulation.log`).
- 3 validation cases passed (`validation-results.csv`).
- Synthesis: 3 logic cells, 0 problems reported (`synthesis.log`).

## Limitations
- Generic synthesis only: no FPGA/ASIC target, timing analysis or hardware test.
- All data is synthetic practice data. `practice-data.csv` was transcribed from a screenshot of the supplied file.

## Screenshots
- `eda-playground-log.png` and `waveform.png`: results from EDA Playground.

