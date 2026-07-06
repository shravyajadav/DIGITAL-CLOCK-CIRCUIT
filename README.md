# Digital Clock Project (Verilog)

## Overview

This project implements a **24-hour digital clock** in Verilog HDL. It
is intended for simulation in **EDA Playground** or any Verilog
simulator.

The design includes: - Clock Divider (simulation-friendly) - Seconds
Counter (00--59) - Minutes Counter (00--59) - Hours Counter (00--23) -
Seven-Segment Display Decoder - Top-Level Digital Clock Module -
Testbench

## Project Files

* `digital\_clock.v` -- Complete design
* `clock\_tb.v` -- Testbench
* `README.md` -- Project documentation

## Simulation

### EDA Playground

1. Open EDA Playground.
2. Paste `digital\_clock.v` into the Design window.
3. Paste `clock\_tb.v` into the Testbench window.
4. Select a Verilog simulator (e.g. Icarus Verilog).
5. Enable waveform generation (GTKWave).
6. Run the simulation.

## Operation

* The clock divider generates a slower clock for simulation.
* The seconds counter increments from 0 to 59.
* When seconds roll over, minutes increment.
* When minutes roll over, hours increment.
* Hours roll over from 23 back to 00.

## Module Hierarchy

&#x20;   digital\_clock
    ├── clock\_divider
    ├── second\_counter
    ├── minute\_counter
    ├── hour\_counter
    └── seven\_segment


## Future Improvements

* Real 50 MHz to 1 Hz divider
* Alarm function
* 12-hour mode with AM/PM
* Stopwatch mode
* Time-setting buttons
* Multiplexed 7-segment display support

## 

