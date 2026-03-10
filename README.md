# VHDL Counter Simulation

This project contains a simple 4-bit synchronous up-counter (`counter.vhd`) and a testbench (`counter_tb.vhd`) for ModelSim simulation. The counter increments on each rising clock edge, wraps from `1111` back to `0000`, and supports active-high reset.

## Run in ModelSim (Transcript)

Enter these commands in order:

```tcl
vlib work
vcom counter.vhd
vcom counter_tb.vhd
vsim work.counter_tb
add wave -r /*
run 500ns
```
