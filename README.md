# Electronic Voting Machine (EVM) Controller Using Verilog

## Project Overview

This project implements an Electronic Voting Machine (EVM) Controller using Verilog HDL. The design uses a Finite State Machine (FSM) to manage voter activation, candidate selection, vote confirmation, cancellation, and result display.

The system supports **3 candidates and up to 8 voters**.

## Features

- Supports 3 candidates and up to 8 voters.
- FSM-based control architecture.
- Candidate selection using input buttons.
- Vote confirmation and cancellation functionality.
- Individual vote counting for each candidate.
- Total vote counting.
- Reset functionality.
- Controlled result display.

## FSM States

| State | Description |
|---|---|
| IDLE | Waits for voter activation or result request |
| READY | Waits for candidate selection |
| SELECTED | Handles candidate confirmation or cancellation |
| VOTED | Indicates successful vote registration |
| RESULT | Enables result display |

## Inputs

| Input | Description |
|---|---|
| `clk` | Clock signal |
| `reset` | Reset signal |
| `voter_enable` | Enables voter interaction |
| `candidate_buttons[2:0]` | Candidate selection inputs |
| `confirm` | Confirms the selected candidate |
| `cancel` | Cancels the current selection |
| `result_enable` | Enables result display |

## Outputs

| Output | Description |
|---|---|
| `votes_0[3:0]` | Vote count for Candidate 0 |
| `votes_1[3:0]` | Vote count for Candidate 1 |
| `votes_2[3:0]` | Vote count for Candidate 2 |
| `total_votes[3:0]` | Total registered votes |

## Tools Used

- Verilog HDL
- Xilinx Vivado
- Vivado Simulator

## Simulation and Verification

The design was simulated in Xilinx Vivado using a dedicated Verilog testbench. The testbench verifies voter activation, candidate selection, vote confirmation, cancellation, invalid candidate selection, vote counting, and result control.

## Simulation Waveform

The following waveform shows the simulation results of the EVM controller using Xilinx Vivado.

![EVM Controller Simulation](evm-simulation-waveform.png)

## Project Structure

```text
evm-controller-verilog/
├── evm_controller.v
├── evm_controller_tb.v
├── evm-simulation-waveform.png
└── README.md
```

## Author

**Vaibhav Tiwari**

