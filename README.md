# GCD Processor on Basys 3

A GCD (Greatest Common Divisor) processor designed in Verilog using structural modeling.
The design is divided into a Control Unit and a Datapath, following the classic
controller-datapath architecture.

The two input numbers are given through the switches of the Basys 3 board,
and the result is shown on the seven segment display.

## How it works
The datapath stores the two numbers in registers and repeatedly subtracts
the smaller number from the larger one. The control unit decides, based on
the comparator output, which register to update. When both numbers become
equal, that value is the GCD.

## Files
| File | Description |
| --- | --- |
| cudu1.v | Top module, connects control unit and datapath |
| cu.v | Control unit (FSM) |
| dug.v | Datapath |
| comparator.v | Compares the two numbers |
| subtractor.v | Subtracts one number from the other |
| mux2.v, mux2_reg.v, mux41.v | Multiplexers |
| reg4.v, mr4.v | Registers |
| Dff.v, Df_p.v | D flip-flops |
| stg12.v, stg3.v | Step-wise stages of the control unit design |
| cclk.v | Clock divider |
| seg7_decoder.v | Seven segment display decoder |
| gcd.xdc | Pin constraints for Basys 3 |

## Tools
- Language: Verilog
- Software: Xilinx Vivado
- Board: Basys 3 (Artix-7)
