# 8-bit Synchronous FIFO using Verilog HDL

## About the Project

This project is about designing and simulating an **8-bit Synchronous FIFO (First-In First-Out)** using Verilog HDL.

A FIFO is a type of memory in which the first data written is also the first data read. In this project, the FIFO can store up to 16 data values, with each value being 8 bits wide.

The main aim of this project was to understand how a FIFO works and how to design and verify it using Verilog.
## FIFO Architecture

The FIFO consists of a memory block with 16 locations, where each location stores 8 bits of data.

The main components used in my design are:

- **FIFO Memory:** Stores the input data temporarily.
- **Write Pointer:** Keeps track of the memory location where the next data will be written.
- **Read Pointer:** Keeps track of the memory location from where the next data will be read.
- **Counter:** Keeps track of the number of data values currently stored in the FIFO.
- **Full Flag:** Indicates when all 16 memory locations are occupied.
- **Empty Flag:** Indicates when the FIFO has no data available to read.

Both read and write operations are synchronized with the same clock signal. The reset signal initializes the pointers, counter, and output data.

## Design Features

- 8-bit data width
- 16 storage locations
- Single clock signal
- Synchronous active-high reset
- Read and write enable signals
- Full and empty status flags
- Protection against writing when the FIFO is full and reading when it is empty

## Project Files

| File Name                | Description                             |
| ------------------------ | --------------------------------------- |
| `design.v`               | Main FIFO design                        |
| `testbench_basic.v`      | Tests basic read and write operations   |
| `testbench_full.v`       | Checks the FIFO full condition          |
| `testbench_empty.v`      | Checks the FIFO empty condition         |
| `testbench_protection.v` | Tests overflow and underflow protection |

## Simulation and Testing

The design was simulated using **Icarus Verilog on EDA Playground**, and the waveforms were viewed using EPWave.

I tested the design under different conditions:

1. Writing and reading data in FIFO order.
2. Checking the full flag after storing 16 values.
3. Checking the empty flag after reading all stored values.
4. Trying to write when the FIFO is already full.
5. Trying to read when the FIFO is empty.

The simulations showed the expected FIFO behavior and status flags for these test cases.

## Simulation Waveforms
The waveform screenshots for the different test cases are included in this repository.
### Basic FIFO Operation
![Basic Waveform](basic_waveform.png)

### FIFO Full Condition
![Full Waveform](full_waveform.png)

### FIFO Empty Condition
![Empty Waveform](empty_waveform.png)

### Overflow and Underflow Protection
![Protection Waveform](protection_waveform.png)


## Tools Used

- Verilog HDL
- Icarus Verilog
- EDA Playground
- EPWave

## What I Learned

While working on this project, I got a better understanding of FIFO operation, read and write pointers, memory storage, status flags, and Verilog testbenches. I also learned how to simulate a digital design and verify its behavior using waveforms.

## Author

Anushka sahu&#x20;

##
## EDA Playground Simulation

I designed and simulated this FIFO using EDA Playground with Icarus Verilog.

**Simulation:**[https://edaplayground.com/x/LP3V](https://edaplayground.com/x/LP3V)

