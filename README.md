<div align="center">

# Multi-Zone Alarm Selection System

---

### Four-Zone Digital Alarm Monitoring System implemented in Verilog HDL on the Vicharak Shrike Lite FPGA

![HDL](https://img.shields.io/badge/HDL-Verilog-245b8f?style=flat-square)
![Board](https://img.shields.io/badge/Board-Vicharak%20Shrike%20Lite-2e8b57?style=flat-square)
![FPGA](https://img.shields.io/badge/FPGA-Renesas%20ForgeFPGA-245b8f?style=flat-square)
![Toolchain](https://img.shields.io/badge/Toolchain-Go%20Configure%20Software%20Hub-536878?style=flat-square)
![Design](https://img.shields.io/badge/Design-Combinational%20Logic-8a5ab5?style=flat-square)
![Verification](https://img.shields.io/badge/Verification-Testbench%20Included-orange?style=flat-square)

<br>

[Overview](#overview) &nbsp; • &nbsp;
[Logic Design](#logic-design) &nbsp; • &nbsp;
[Architecture](#architecture) &nbsp; • &nbsp;
[Hardware & Pinout](#hardware--pinout) &nbsp; • &nbsp;
[Verification](#verification) &nbsp; • &nbsp;
[Getting Started](#getting-started) &nbsp; • &nbsp;
[Project Documents](#project-documents) &nbsp; • &nbsp;
[Contributors](#contributors)

</div>

---

## Overview

The **Multi-Zone Alarm Selection System** is a Verilog-based digital alarm controller designed to identify and indicate alarm conditions across four zones. Two selection switches determine the active zone, while a dedicated alarm input enables or disables the system.

Each zone is represented by an individual LED. An audible buzzer is activated for **Zones 2, 3 and 4**, while **Zone 1 is configured as a silent zone**. The design uses combinational logic and is targeted for implementation on the **Vicharak Shrike Lite FPGA development board**.

| Metric | Value |
|---|---|
| Project title | Multi-Zone Alarm Selection System |
| Course | CSE 2596 – FPGA Programming for IoT |
| Target platform | Vicharak Shrike Lite FPGA |
| Hardware description language | Verilog HDL |
| Design type | Combinational digital logic |
| Zone selection | Two-bit, 1-of-4 decoding |
| Inputs | 3 (`alarm_in`, `switch1`, `switch2`) |
| Outputs | 4 LEDs and 1 buzzer |
| Output-enable signals | 5 |
| FPGA development environment | Renesas Go Configure Software Hub / ForgeFPGA |

### Quick links

| Resource | Description |
|---|---|
| [Verilog RTL source](Multi_Zone_Alarm_Selection_System/src/main.v) | Main `alarm_system` module |
| [Verilog testbench](Multi_Zone_Alarm_Selection_System/testbench/multizone_alarm_selection_system_tb.v) | Test stimulus and output checks |
| [GPIO pin assignment CSV](Multi_Zone_Alarm_Selection_System/docs/pin_aasignments.csv) | Signal-to-GPIO mapping transcribed from the supplied I/O Planner screenshots |
| [Gate-level logic diagram](Multi_Zone_Alarm_Selection_System/images/gate_level_logic_diagram.png) | Combinational logic architecture |
| [Simulation waveform](Multi_Zone_Alarm_Selection_System/images/simulation_waveform.png) | Supplied functional simulation waveform |
| [Hardware demonstration photos](images/hardware_setup/) | Prototype photographs for the four zone states |

> **Implementation note:** The RTL included in this repository expresses the intended truth table described below. Verify the design against the final I/O Planner configuration and run the testbench in your simulator before using or reporting the implementation as verified.

## Logic Design

The alarm input `A` enables the zone decoder. The selection inputs `S1` and `S2` choose one of four zone outputs.

### Boolean expressions

Let `A = alarm_in`, `S1 = switch1`, and `S2 = switch2`.

| Output | Boolean expression | Zone selection |
|---|---|---|
| `led1` | `A · S1 · S2` | Zone 1 (`S1S2 = 00`) |
| `led2` | `A · S1 · S2'` | Zone 2 (`S1S2 = 01`) |
| `led3` | `A · S1' · S2` | Zone 3 (`S1S2 = 10`) |
| `led4` | `A · S1' · S2'` | Zone 4 (`S1S2 = 11`) |
| `buzzer` | `led1 + led2 + led3 + led4` | Audible alert for Zones 2–4 |

The five output-enable signals (`led1_en` to `led4_en`, and `buzzer_en`) are held at logic HIGH.

### Truth table

| Alarm (`A`) | Switch 1 (`S1`) | Switch 2 (`S2`) | Selected zone | LED output | Buzzer |
|:---:|:---:|:---:|---|---|:---:|
| 0 | X | X | None | All OFF | OFF |
| 1 | 1 | 1 | Zone 4 | `led4` | ON |
| 1 | 1 | 0 | Zone 3 | `led3` | ON |
| 1 | 0 | 1 | Zone 2 | `led2` | ON |
| 1 | 0 | 0 | Zone 1 | `led1` | ON |

`X` represents a don't-care condition when the alarm input is LOW.

### RTL implementation

The main RTL file is [`main.v`](Multi_Zone_Alarm_Selection_System/src/main.v).

```verilog
assign led1 =  ~alarm_in &  switch1 &  switch2;
assign led2 =  ~alarm_in &  switch1 & ~switch2;
assign led3 =  ~alarm_in & ~switch1 &  switch2;
assign led4 =  ~alarm_in & ~switch1 & ~switch2;

assign buzzer = led1 | led2 | led3 | led4;
```

## Architecture

The system follows an input-decode-output architecture:

**Alarm and selection switches → combinational zone decoder → LED indicators and buzzer**

<p align="center">
  <img src="Multi_Zone_Alarm_Selection_System/images/gate_level_logic_diagram.png" alt="Gate-level combinational logic diagram" width="96%">
  <br><em>Gate-level combinational logic of the Multi-Zone Alarm Selection System.</em>
</p>

## Hardware & Pinout

### Hardware requirements

| Component | Quantity | Function |
|---|:---:|---|
| Vicharak Shrike Lite FPGA board | 1 | FPGA implementation platform |
| Push buttons / switches | 3 | Alarm and zone-selection inputs |
| LEDs | 4 | Visual zone indication |
| Buzzer | 1 | Audible alert |
| 270 Ω resistors | 4 | LED current limiting |
| 10 kΩ resistors | 3 | Input biasing, as required by the circuit |
| Breadboard | 1 | Circuit prototyping |
| Jumper wires | As required | Electrical connections |

### GPIO pin assignment

The table below is transcribed from the I/O Planner screenshots supplied with the project. Check the final exported pin configuration before programming or rewiring the board.

| Signal | I/O Planner entry | Package pin | Direction |
|---|---|:---:|---|
| `alarm_in` | `GPIO14_IN` | 5 | Input |
| `switch1` | `GPIO13_IN` | 4 | Input |
| `switch2` | `GPIO15_IN` | 6 | Input |
| `led1` | `GPIO0_OUT` | 13 | Output |
| `led2` | `GPIO1_OUT` | 14 | Output |
| `led3` | `GPIO17_OUT` | 8 | Output |
| `led4` | `GPIO18_OUT` | 9 | Output |
| `buzzer` | `GPIO7_OUT` | 20 | Output |

For the complete mapping and signal notes, see [`Multi_Zone_Alarm_Selection_System/docs/pin_aasignments.csv`](Multi_Zone_Alarm_Selection_System/docs/pin_aasignments.csv).

### Hardware prototype

The following photographs document the supplied breadboard prototype and zone-selection states.

| Alarm / switch condition | Prototype photograph |
|---|---|
| Alarm OFF · S1 OFF · S2 OFF | ![Alarm disabled](Multi_Zone_Alarm_Selection_System/images/hardware_setup/alarm_in_OFF_sw1_OFF_sw2_OFF.png) |
| Alarm ON · S1 OFF · S2 OFF · Zone 4 | ![Zone 4 selected](Multi_Zone_Alarm_Selection_System/images/hardware_setup/alarm_in_ON_sw1_OFF_sw2_OFF.png) |
| Alarm ON · S1 OFF · S2 ON · Zone 3 | ![Zone 3 selected](Multi_Zone_Alarm_Selection_System/images/hardware_setup/alarm_in_ON_sw1_OFF_sw2_ON.png) |
| Alarm ON · S1 ON · S2 OFF · Zone 2 | ![Zone 2 selected](Multi_Zone_Alarm_Selection_System/images/hardware_setup/alarm_in_ON_sw1_ON_sw2_OFF.png) |
| Alarm ON · S1 ON · S2 ON · Zone 1 | ![Zone 1 selected](Multi_Zone_Alarm_Selection_System/images/hardware_setup/alarm_in_ON_sw1_ON_sw2_ON.png) |

Additional component references: [LED output](Multi_Zone_Alarm_Selection_System/images/pin_assignment/led_output.png) · [Selection switches](Multi_Zone_Alarm_Selection_System/images/pin_assignment/selection_switch.png) · [Alarm input reference](Multi_Zone_Alarm_Selection_System/images/pin_assignment/alarm_in.png) · [Buzzer reference](Multi_Zone_Alarm_Selection_System/images/pin_assignment/buzzer.png).

## Verification

### Test scenarios

The testbench at [`multizone_alarm_selection_system_tb.v`](Multi_Zone_Alarm_Selection_System/testbench/multizone_alarm_selection_system_tb.v) applies the alarm-disabled state and each of the four zone-selection combinations.

| Test case | Alarm | S1 | S2 | Expected LED output | Expected buzzer |
|:---:|:---:|:---:|:---:|---|:---:|
| TC-01 | 0 | 0 | 0 | All OFF | OFF |
| TC-02 | 1 | 0 | 0 | `led4` ON | ON |
| TC-03 | 1 | 0 | 1 | `led3` ON | ON |
| TC-04 | 1 | 1 | 0 | `led2` ON | ON |
| TC-05 | 1 | 1 | 1 | `led1` ON | ON |
| TC-06 | 0 | 1 | 1 | All OFF | OFF |

### Simulation waveform

<p align="center">
  <img src="Multi_Zone_Alarm_Selection_System/images/simulation_waveform.png" alt="Functional simulation waveform" width="100%">
  <br><em>Functional simulation waveform supplied with the project material.</em>
</p>

The waveform is included as project evidence/reference. Re-run the supplied testbench to independently reproduce and confirm the simulation results.

## Getting Started

### Repository layout

```text
Multi-Zone-Alarm-Selection-System/
├── README.md
└── Multi_Zone_Alarm_Selection_System/
    ├── src/main.v
    ├── testbench/multizone_alarm_selection_system_tb.v
    ├── docs/pin_aasignments.csv
    └── images/
        ├── gate_level_logic_diagram.png
        ├── simulation_waveform.png
        ├── hardware_setup/
        └── pin_assignment/
```

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/Multi-Zone-Alarm-Selection-System.git
cd Multi-Zone-Alarm-Selection-System
```

### 2. Run the testbench with Icarus Verilog

```bash
iverilog -g2012 -o alarm_sim Multi_Zone_Alarm_Selection_System/src/main.v Multi_Zone_Alarm_Selection_System/testbench/multizone_alarm_selection_system_tb.v
vvp alarm_sim
```

### 3. Synthesize and configure the FPGA

1. Open the project in the Renesas Go Configure Software Hub / ForgeFPGA environment.
2. Select the appropriate Vicharak Shrike Lite target.
3. Add `Multi_Zone_Alarm_Selection_System/src/main.v` as the RTL source.
4. Apply the verified GPIO assignments using the I/O Planner.
5. Run synthesis and review the tool reports.
6. Generate the FPGA programming bitstream.
7. Program the board using the supported Shrike Lite workflow.
8. Connect the switches, LEDs and buzzer, then check each truth-table condition.

## Project Documents

Use these repository links to open the project files directly:

| Document / asset | Open |
|---|---|
| Main Verilog source | [alarm_system.v](Multi_Zone_Alarm_Selection_System/src/main.v) |
| Verilog testbench | [alarm_system_tb.v](Multi_Zone_Alarm_Selection_System/testbench/multizone_alarm_selection_system_tb.v) |
| GPIO pin assignment CSV | [pin_assignment.md](Multi_Zone_Alarm_Selection_System/docs/pin_aasignments.csv) |
| Gate-level logic diagram | [gate_level_logic_diagram.webp](Multi_Zone_Alarm_Selection_System/images/gate_level_logic_diagram.png) |
| Functional simulation waveform | [simulation_waveform.webp](Multi_Zone_Alarm_Selection_System/images/simulation_waveform.png) |
| Hardware prototype – all states | [Open hardware photographs](images/hardware_setup/) |

## Contributors

**Group 10 · Section 25E1L1**

| Name | Registration number | Role |
|---|---|---|
| Rudra Prasad Jena | 25E110A46 | Project Leader |
| Somya Subham Nayak | 25E114A70 | Team Member |
| Abhijeet Rout | 25E118B51 | Team Member |
| Smruti Ranjan Nayak | 25E114B05 | Team Member |

### Faculty mentors

- Dr. Biswaranjan Swain
- Dr. Anindita Chakraborty

## Acknowledgement

Developed as part of **CSE 2596 – FPGA Programming for IoT** at the **Institute of Technical Education and Research (ITER), Siksha 'O' Anusandhan (Deemed to be University)**.

---

<div align="center">

**Multi-Zone Alarm Selection System**  
*Designed and developed by Group 10 · ITER, SOA*

[Back to top](#multi-zone-alarm-selection-system)

</div>
