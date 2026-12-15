1. Project Overview
This project documents the simulation waveforms and timing assumptions of a digital controller using Verilog. The project uses the supplied fictional practice dataset.


2. Tools Used
- EDA Playground
- Icarus Verilog
- EPWave
- Verilog

3. Design Logic
The Boolean expression implemented is:
Y = (~reset) & enable & input_a & input_b
The output is HIGH only when reset is LOW and enable, input_a and input_b are HIGH.


4. Simulation Procedure
1. Loaded the Verilog design into EDA Playground.
2. Added the testbench and selected Icarus Verilog.
3. Executed the simulation.
4. Checked the expected and observed outputs.
5. Generated and viewed the waveform using EPWave.
6. Captured the simulation output and waveform as evidence.


5. Timing Assumptions
- Simulation time unit: 1 ns.
- Simulation precision: 1 ps.
- Each test case is held for 10 ns.
- Output is checked 1 ns after input changes.
- The design is combinational and has no clock input.
- The 1 ns interval is a simulation observation interval, not a measured physical propagation delay.


6. Validation
Three validation categories were checked:
| Test case                 | Expected output |
| Normal input              |       1         |
| Missing/unknown input (X) |       X         |
| Constraint violation (Z)  |       X         |
Expected and observed results are recorded in the validation results file. Actual PASS/FAIL status is based on simulator evidence.


7. Evidence
The submission includes:
- EDA Playground simulation console screenshot.
- EPWave waveform screenshot showing reset, enable, input_a, input_b and y.
- Validation results.


8. Assumptions and Limitations
- Normal operating inputs are binary 0 and 1.
- X and Z are used only for simulation validation.
- The supplied practice dataset contains 16 synthetic records.
- No physical timing analysis or hardware implementation was performed.
- The results represent functional RTL simulation only.


9. Conclusion
The digital controller was implemented and simulated using Verilog. The waveform and timing behavior were documented, and validation was performed by comparing expected and observed outputs.

The submission provides the simulation report, validation evidence and files required to reproduce the work.
