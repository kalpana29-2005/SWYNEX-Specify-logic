
# Design Assumptions and Decisions

## 1. Project
Digital Controller - Task 1

## 2. Input Signals

- reset: Active-HIGH reset signal.
- enable: Controller enable signal.
- input_a: First data input.
- input_b: Second data input.

## 3. Output Signal

- output_y: Digital controller output.

## 4. Logic Specification

Boolean expression:

Y = (~reset) & enable & input_a & input_b

## 5. Design Decisions

1. Reset is assumed to be active HIGH.
2. Reset has priority over all other inputs.
3. Output becomes 0 when reset is HIGH.
4. Output becomes 1 only when reset is LOW and all other inputs are HIGH.
5. The design uses combinational logic.
6. A continuous assignment statement is used in Verilog.

## 6. Clock Assumptions

- No clock signal is specified in the supplied dataset.
- The implemented logic is combinational.
- No sequential elements are used.

## 7. Limitations

- No clock or timing constraints were supplied.
- No synthesis or physical implementation was performed.
- Verification is limited to functional simulation.
- Reset polarity is an explicit design assumption.
