# week3-4bit-synchronous-up-counter
Week 3 HDL project implementing a 4-bit Synchronous Up-Counter with Active-Low Asynchronous Reset using Verilog HDL, including testbench verification and simulation waveform.
# Week 3: Simple 4-Bit Synchronous Up-Counter with Reset

## Objective
To design and verify a 4-bit synchronous up-counter using Verilog HDL with an active-low reset.

## Design Description
- 4-bit output register: `count[3:0]`
- Clock input: `clk`
- Active-low reset: `rst_n`
- Counter increments by 1 on every positive clock edge.
- When reset is active (`rst_n = 0`), count becomes 0.
- Counter rolls over from 15 (F) to 0.

## Verification
The testbench verifies:
- Reset operation
- Counting from 0 to 15
- Rollover from 15 to 0

All test cases passed successfully.

## Simulation
Simulator: Icarus Verilog  
Waveform: `week3_counter_waveform.png`

## Files
- `design.sv` - Counter design module
- `testbench.sv` - Testbench verification
- `week3_counter_waveform.png` - Simulation waveform
