# SWYNEX - Task 2: Write Verilog (Digital Controller)

## Project Overview
Implemented and verified a combinational Digital Controller in Verilog based on the supplied synthetic dataset (`practice-data (1).csv`).

## Logic Implemented
`out = (~reset) & enable & input_a & input_b`
- When `reset = 1`, output is always `0` (Reset priority).
- When `reset = 0` and `enable = 0`, output is `0`.
- When `reset = 0` and `enable = 1`, output is `input_a & input_b` (only T08 produces `1`).

## Assumptions & Limitations
- **Assumptions:** Modeled as a purely combinational circuit from the 16-row truth table.
- **Limitations:** No clock or sequential registers are included since the supplied dataset is combinational.

## Validation & Evidence
- Verified all 16 test cases (T01–T16) using Icarus Verilog on EDA Playground.
- Waveform screenshot included: `Screenshot 2027-01-01 203144.png`
- Validation summary filled in: `validation-template (1).csv`
