# AHB to APB Bridge

## Introduction

In modern electronic systems, many System-on-Chip (SoC) and embedded designs are based on the AMBA (Advanced Microcontroller Bus Architecture) protocol introduced by ARM. AMBA provides a standardized framework that enables efficient communication between processors, memories, and peripheral devices.

Within the AMBA architecture, two primary buses are used:

**AHB (Advanced High-Performance Bus):**
Used for high-speed data transfers between performance-critical components such as processors, memories, and high-speed peripherals. It operates at a high clock frequency, supports pipelining, and enables fast, efficient data movement.

**APB (Advanced Peripheral Bus):**
Used for low-speed communication with peripheral devices like sensors, GPIOs, and timers. It operates at a lower clock frequency, is non-pipelined, and is therefore simpler and more power-efficient—but slower than AHB.

Because of these differences in speed, complexity, and timing, direct connection between AHB and APB is not feasible. Such direct interfacing could lead to synchronization issues, data corruption, or read/write errors.

To solve this, an **AHB to APB Bridge** is designed. This bridge serves as an interface that ensures reliable and synchronized communication between the high-speed AHB and the low-speed APB. It translates address, data, and control signals while maintaining AMBA protocol compliance.

## Key Features

The proposed AHB to APB Bridge provides:

- Reliable data transfer between AHB and APB without timing violations
- Seamless synchronization between high-speed and low-speed clock domains
- Support for single read, single write, burst read, and burst write operations
- Accurate handling of all state transitions as per AMBA specifications
- Smooth switching between read-to-write and write-to-read operations for both single and burst transfers

By implementing this bridge, efficient communication is achieved between high-performance and low-performance subsystems, ensuring smooth operation and robust data integrity within the SoC.

## Module Description

The project consists of six modules in total — three design modules and three verification modules.

### 1. AHB Slave Interface (Design Module)

- This module acts as the pipeline stage of the bridge.
- It stores address and data information for the previous two clock cycles and generates the necessary internal control signals.
- It also includes decision logic to determine which peripheral should be connected during the transfer.

### 2. APB FSM Controller (Design Module)

- This module implements the Finite State Machine (FSM) that governs the bridge operation.
- It manages different transfer scenarios:
  - Single read
  - Single write
  - Burst read
  - Burst write
- Since AHB and APB operate at different speeds, this controller introduces appropriate wait cycles on the AHB side while ensuring correct data transfer timing for the APB.
- Each state in the FSM corresponds to a particular operation phase, with specific combinational and sequential output logic determining the next state and control signals.

### 3. Bridge_Top (Design Module)

- This is the top-level integration module of the bridge.
- It instantiates both the AHB Slave Interface and the APB FSM Controller, interconnecting them to form the complete bridge architecture.
- All signal paths between AHB and APB are routed through this module, ensuring correct functionality and protocol compliance.

### 4. AHB Master (Verification Module)

- This module is used only for verification.
- It acts as a stimulus generator that mimics the behavior of a real AHB master, generating necessary signals such as address, data, and control inputs to test the bridge design.

### 5. APB Interface (Verification Module)

- This module represents the peripheral side of the bridge during testing.
- It captures signals from the bridge and transfers them to the simulated APB environment.
- Like the AHB Master, it is used only for testing and validation of the bridge design.

### 6. Testbench (top_tb)

- This is the top-level simulation environment.
- It instantiates the AHB Master, Bridge_Top, and APB Interface modules, providing the complete setup for functional verification of the AHB to APB Bridge under various transaction scenarios.

## Documentation
- **AMBA Modules** | Chapter 4 | [Click Here](https://drive.google.com/file/d/1gOK94vfHI5Urq55PGMqZDCBGWLi_T-J1/view?usp=drive_link)
- **AMBA Specifications** | Chapter 1, 2, 3, and 5 | [Click Here](https://drive.google.com/file/d/1ucaAis54SSL56JUPu5z9Kv9zl3bkBVYE/view?usp=sharing)

## Tools and Language
- **HDL Used**: Verilog
- **Tool Used**: Xilinx Vivado
