# SystemVerilog-Memory-Verification
A functional verification environment for a synchronous memory design using SystemVerilog, including transaction generation, mailbox communication, BFM, read/write operations and simulation-based verification.
# 16×8 Memory Verification Using SystemVerilog

## Project Overview

This project implements a **16×8 synchronous memory design** and verifies its read and write operations using a SystemVerilog-based testbench.

The verification environment is developed using a modular, class-based architecture. It uses transaction generation, a Bus Functional Model (BFM), a monitor, a scoreboard and functional coverage to verify memory functionality.

## Memory Specifications

| Parameter | Description | Value |
|---|---|---|
| DEPTH | Number of memory locations | 16 |
| WIDTH | Data width | 8 bits |
| ADDR_WIDTH | Address width | 4 bits |
| Capacity | Total memory capacity | 128 bits |
| Reset | Reset type | Synchronous, active-high |
| Clock | Clock period | 10 ns |

### DUT Interface Signals

| Signal | Direction | Description |
|---|---|---|
| clk_i | Input | Clock signal |
| rst_i | Input | Active-high reset |
| wr_rd_i | Input | Selects write or read operation |
| addr_i | Input | Memory address |
| wdata_i | Input | Write data |
| rdata_o | Output | Read data |
| valid_i | Input | Indicates a valid request |
| ready_o | Output | Indicates DUT readiness |

### Read and Write Operations

- **Write operation:** When `valid_i` and `wr_rd_i` are asserted, the memory stores `wdata_i` at the specified address.
- **Read operation:** When `valid_i` is asserted and `wr_rd_i` is deasserted, the memory returns the stored data through `rdata_o`.
- **Reset operation:** When `rst_i` is asserted, the memory locations and output registers are cleared.

## Verification Architecture

The testbench is organized into the following components:

### 1. Transaction (`memory_tx.sv`)
- Defines the memory transaction class.
- Uses random variables for operation, address and write data.
- Uses `randc` for cyclic address randomization.
- Provides a print function to display transaction details.
- Uses a soft constraint to prefer write operations by default.

### 2. Generator (`memory_generator.sv`)
- Generates randomized memory transactions.
- Supports different test scenarios.
- Sends transactions to the BFM through a mailbox.
- Maintains the generated transaction count.

### 3. BFM (`memory_BFM.sv`)
- Receives transactions from the generator.
- Drives the memory interface signals.
- Waits for the DUT ready signal.
- Captures read data from the DUT.

### 4. Monitor (`memory_monitor.sv`)
- Observes memory interface activity.
- Captures read and write transactions.
- Sends monitored transactions to the scoreboard and coverage components.

### 5. Scoreboard (`memory_scoreboard.sv`)
- Maintains a reference memory using an associative array.
- Stores expected data for write operations.
- Compares actual read data with expected data.
- Tracks matching and mismatching transactions.

### 6. Coverage (`memory_coverage.sv`)
- Collects functional coverage using a covergroup.
- Covers read and write operations.
- Tracks address coverage.
- Includes a cross between operation type and address.

### 7. Agent (`memory_agent.sv`)
- Integrates the generator, BFM, monitor and coverage.
- Runs these components concurrently.

### 8. Environment (`memory_environment.sv`)
- Instantiates the agent and scoreboard.
- Starts the verification components concurrently.

### 9. Top Module (`memory_top.sv`)
- Instantiates the DUT and interface.
- Generates the clock.
- Applies reset.
- Starts the verification environment.
- Checks scoreboard results and reports the test status.

## Test Scenarios

The generator contains the following test scenarios:

| Test name | Description |
|---|---|
| `test_1wr` | Performs one write operation |
| `test_5wr` | Performs five write operations |
| `test_nwr` | Performs COUNT write operations |
| `test_1wr_1rd` | Writes and reads from the same address |
| `test_5wr_5rd` | Performs five writes followed by five corresponding reads |
| `test_nwr_nrd` | Performs COUNT writes followed by corresponding reads |
| `test_unq_addr_loc` | Generates transactions using cyclic addresses and reads back the corresponding locations |

## Inter-Component Communication

Mailboxes are used to transfer transactions between verification components.

| Mailbox | Communication |
|---|---|
| `gen2bfm` | Generator → BFM |
| `mon2sbd` | Monitor → Scoreboard |
| `mon2cov` | Monitor → Coverage |

## Project File Structure

```text
Memory_Verification/
│
├── memory.sv
├── memory_common.sv
├── memory_interface.sv
├── memory_tx.sv
├── memory_generator.sv
├── memory_BFM.sv
├── memory_monitor.sv
├── memory_coverage.sv
├── memory_scoreboard.sv
├── memory_agent.sv
├── memory_environment.sv
├── memory_top.sv
└── list.svh
```

## SystemVerilog Concepts Used

- Classes and objects
- Randomization and constraints
- `rand` and `randc`
- Mailboxes
- Virtual interfaces
- Clocking blocks
- Tasks and functions
- Associative arrays
- Covergroups and coverpoints
- Cross coverage
- Fork and join
- Modular testbench architecture

## Expected Verification Result

The scoreboard compares the monitored read data against the reference memory model.

- Matching read data increments the match counter.
- Incorrect read data increments the mismatch counter.
- Functional coverage tracks the exercised operations and addresses.

A successful verification run should complete the selected test, report the expected match count and show zero mismatches.

**Note:** Test configuration, transaction counting, BFM timing and coverage-bin declarations must be validated before treating the simulation result as passing.

## Tools
- **QuestaSim** – SystemVerilog compilation, simulation and debugging
- **SystemVerilog** – DUT and verification testbench development
- **Git and GitHub** – Source code management and project documentation


## Author

**Kanchani Hemalatha**

VLSI Design and Verification
