# Viterbi Encoder using Verilog HDL

This project implements a Viterbi encoder (convolutional encoder) using Verilog HDL. 
The encoder takes a binary input stream and generates encoded output based on defined 
constraint length and generator polynomials, used for error correction in digital 
communication systems.

## Features
- RTL implementation of convolutional encoding logic
- Simulation and waveform verification
- Parameterizable constraint length and code rate

## Files
- viterbi_encoder.v - Main encoder design
- viterbi_tb.v - Testbench for simulation

## Tools Used
- Xilinx Vivado 

## How It Works
The encoder takes a serial binary input and processes it through shift registers 
and XOR logic based on the generator polynomials to produce the encoded output 
stream, which is then verified through simulation waveforms.
