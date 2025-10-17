# I2C Protocol Implementation in VHDL

This repository contains the VHDL implementation of the **I2C (Inter-Integrated Circuit)** communication protocol, designed and simulated using **Xilinx Vivado**. 🚀

## Project Description

The I2C protocol is a synchronous, multi-master, multi-slave, serial communication bus. This project provides the fundamental VHDL modules for an I2C controller, including both master and slave logic, to facilitate communication between integrated circuits.

## File Structure

The main source files for this project are:

- `I2C_Protocol.vhd`: The core VHDL source code for the I2C controller module.
- `I2C_TB.vhd`: The VHDL testbench used to simulate and verify the functionality of the I2C module.

## How to Use

To run this project:

1.  Clone the repository to your local machine.
2.  Create a new project in Xilinx Vivado.
3.  Add the `I2C_Protocol.vhd` file as a design source and `I2C_TB.vhd` as a simulation source.
4.  Launch the behavioral simulation to run the testbench.
