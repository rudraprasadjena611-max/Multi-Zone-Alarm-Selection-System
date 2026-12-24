
# Multi-Zone Alarm Selection System

### FPGA-Based Digital Alarm Monitoring and Zone Selection Using Verilog HDL

<p align="center">
  <strong>Course:</strong> CSE 2596 – FPGA Programming for IoT
  <br>
  <strong>Platform:</strong> Vicharak Shrike Lite FPGA
  <br>
  <strong>HDL:</strong> Verilog
</p>

---

## 1. Project Overview

The **Multi-Zone Alarm Selection System** is an FPGA-based digital logic project designed to provide zone-specific alarm indication using a 1:4 demultiplexer-based selection mechanism.

The system monitors four independent zones through a combination of one alarm input and two selection switches. Based on the switch configuration, the system activates the corresponding LED indicator when an alarm condition is detected.

An additional buzzer provides an audible alert for Zones 2, 3, and 4, while Zone 1 operates without an audible alert.

The design is developed using **Verilog Hardware Description Language (HDL)** and implemented on the **Vicharak Shrike Lite FPGA development board**.

## 2. Project Objectives

- Design a four-zone alarm selection system using digital logic.
- Implement 1:4 demultiplexer functionality using Verilog HDL.
- Use two selection switches to identify one of four zones.
- Activate the corresponding LED based on the selected zone and alarm input.
- Implement zone-dependent buzzer control.
- Demonstrate FPGA-based hardware implementation and digital logic verification.

## 3. System Architecture

The system consists of three input signals and five primary output indicators.

### Input Signals

| Signal | Description |
|---|---|
| `alarm_in` | Enables or disables the alarm system |
| `switch1` | First zone selection input |
| `switch2` | Second zone selection input |

### Output Signals

| Signal | Description |
|---|---|
| `led1` | Zone 1 indicator |
| `led2` | Zone 2 indicator |
| `led3` | Zone 3 indicator |
| `led4` | Zone 4 indicator |
| `buzzer` | Audible alarm output |

The design also includes individual output-enable signals for all LEDs and the buzzer.

## 4. Functional Description

The two selection switches determine the active zone. The alarm input controls whether the selected zone is activated.

### Zone Selection Table

| Alarm | Switch 1 | Switch 2 | Selected Zone | LED | Buzzer |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 0 | X | X | None | All OFF | OFF |
| 1 | 0 | 0 | Zone 4 | LED 4 | ON |
| 1 | 0 | 1 | Zone 3 | LED 3 | ON |
| 1 | 1 | 0 | Zone 2 | LED 2 | ON |
| 1 | 1 | 1 | Zone 1 | LED 1 | OFF |

*X represents a don't-care condition.*

### Operating Principle

1. The system receives the alarm signal through `alarm_in`.
2. The two selection switches determine the required zone.
3. The corresponding LED is activated when the alarm input is HIGH.
4. The buzzer is activated for Zones 2, 3, and 4.
5. When the alarm input is LOW, all zone indicators and the buzzer remain OFF.

## 5. Boolean Logic Design

The system uses the following Boolean expressions:

**LED Control Logic**

```verilog
assign led1 = ~alarm_in & switch1 & switch2;
assign led2 = ~alarm_in & switch1 & ~switch2;
assign led3 = ~alarm_in & ~switch1 & switch2;
assign led4 = ~alarm_in &~switch1 & ~switch2;

```

**Buzzer Control Logic**

```verilog
assign buzzer =led1| led2 | led3 | led4;
```

**Output Enable Logic**

All output-enable signals are maintained at logic HIGH.

```verilog
assign led1_en = 1'b1;
assign led2_en = 1'b1;
assign led3_en = 1'b1;
assign led4_en = 1'b1;
assign buzzer_en = 1'b1;
```

## 6. Hardware Requirements

| Component | Quantity |
|---|---:|
| Vicharak Shrike Lite FPGA Board | 1 |
| Push Buttons | 3 |
| LEDs | 4 |
| Buzzer | 1 |
| 270Ω Resistors | 4 |
| 10KΩ Resistors | 3 |
| Breadboard | 1 |
| Jumper Wires | As required |

## 7. Software and Development Tools

| Software / Tool | Purpose |
|---|---|
| Verilog HDL | RTL design development |
| Renesas Go Configure Software Hub | FPGA development environment |
| ForgeFPGA | Synthesis and bitstream generation |
| I/O Planner | FPGA pin configuration |
| Thonny IDE | Hardware interaction |
| Shrike MicroPython Library | Board-level interfacing |
| Windows 11 | Development environment |

## 8. FPGA Pin Configuration

The following pin assignments are the project's intended signal mapping and should be verified against the final I/O Planner configuration.

| Signal | FPGA GPIO |
|---|---|
| `alarm_in` | GPIO17_IN |
| `switch1` | GPIO0_IN |
| `switch2` | GPIO1_IN |
| `led1` | GPIO18_OUT |
| `led2` | GPIO11_OUT |
| `led3` | GPIO13_OUT |
| `led4` | GPIO15_OUT |
| `buzzer` | GPIO7_OUT |

## 9. Repository Structure

```text
Multi-Zone-Alarm-Selection-System/
│
├── src/
│   └── alarm_system.v
│
├── testbench/
│   └── alarm_system_tb.v
│
├── docs/
│   └── Project_Presentation.pdf
│
├── images/
│   ├── FPGA_Board.jpg
│   └── Hardware_Setup.jpg
│
├── README.md
└── .gitignore
```

## 10. Implementation Workflow

The project follows the standard FPGA development process:

**Step 1 – RTL Design**

Develop the alarm selection logic using Verilog HDL.

**Step 2 – Testbench Development**

Create a Verilog testbench to verify all zone-selection combinations and alarm conditions.

**Step 3 – RTL Synthesis**

Synthesize the Verilog design using the ForgeFPGA development environment.

**Step 4 – I/O Configuration**

Assign the input and output signals to the appropriate FPGA GPIO pins.

**Step 5 – Bitstream Generation**

Generate the FPGA configuration bitstream.

**Step 6 – FPGA Programming**

Program the Vicharak Shrike Lite FPGA board.

**Step 7 – Hardware Verification**

Connect the switches, LEDs, and buzzer, then verify the system's operation for all four zones.

## 11. Verification and Testing

The testbench is designed to verify the following conditions:

- Alarm disabled condition.
- Zone 1 selection.
- Zone 2 selection.
- Zone 3 selection.
- Zone 4 selection.
- Correct buzzer activation and deactivation.

Expected results are defined in the zone selection table.

Actual simulation and hardware test results should be added to this section after verification.

## 12. Project Team

**Group Number:** 10  
**Section:** 25E1L1

| Team Member | Registration Number | Responsibility |
|---|---|---|
| Rudra Prasad Jena | 25E110A46 | Project Leader |
| Somya Subham Nayak | 25E114A70 | Team Member |
| Abhijeet Rout | 25E118B51 | Team Member |
| Smruti Ranjan Nayak | 25E114B05 | Team Member |

### Faculty Mentors

- Dr. Biswaranjan Swain
- Dr. Anindita Chakraborty

## 13. Applications

- Multi-zone security monitoring systems.
- Industrial alarm indication systems.
- Room-wise monitoring and alert systems.
- Digital logic and FPGA learning applications.
- Basic zone-based safety alert prototypes.

## 14. Conclusion

The Multi-Zone Alarm Selection System demonstrates the practical application of combinational digital logic, demultiplexer functionality, and FPGA-based hardware design.

By integrating Verilog HDL with the Vicharak Shrike Lite FPGA platform, the project provides a structured approach to zone selection, visual alarm indication, and audible alert generation.

The project also provides practical experience in RTL development, simulation, synthesis, FPGA pin configuration, and hardware implementation.

---

## Academic Information

**Course:** CSE 2596 – FPGA Programming for IoT  
**Project Title:** Multi-Zone Alarm Selection System  
**Institution:** Institute of Technical Education and Research (ITER)  
**University:** Siksha 'O' Anusandhan (Deemed to be University)

---

<p align="center">
  <strong>Developed as part of the FPGA Programming for IoT course.</strong>
</p>

