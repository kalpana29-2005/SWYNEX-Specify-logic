# Swynex VLSI Design Internship - Task 1: Specify Logic

Logic specification for a simulated digital controller (fictional practice case).

## Logic
`output_y = ~reset & enable & input_a & input_b`

| reset | enable | input_a | input_b | output_y |
|---|---|---|---|---|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

X = don't care.

## Clock and Reset Assumptions
- The design is combinational, so no clock is used.
- Reset is active high and forces the output to 0 immediately.
- When enable is 0, the output is 0.

## Project Structure
| Folder | Contents |
|---|---|
| Original_Inputs | Supplied practice files |
| Documentation | Design assumptions and truth table |
| RTL | Verilog design |
| Testbench | Verilog testbench |
| Verification | Simulation log and validation results |
| Evidence | Simulation screenshots and waveforms |

## Workflow
Practice data → truth table → RTL → testbench → simulation → validation

## How to Run
From the project folder, using Icarus Verilog:

```
iverilog -o sim RTL/digital_controller.v Testbench/digital_controller_tb.v
vvp sim
```

## Validation
The normal, missing-input and constraint-violation cases are recorded in [validation_results.csv](Verification/validation_results.csv).

## Limitations
- Simulation only; no synthesis, timing analysis or hardware test.
- The hardware does not detect missing input values.

## Evidence
![Simulation output](Evidence/simulation_output.png)




![Waveform](Evidence/waveform.png)





![Waveform 2](Evidence/waveform_2.jpeg)