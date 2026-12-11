# FPGA-Based 2D Radar System

## Overview

A 2D ultrasonic radar demonstrator developed on the DE1-SoC FPGA platform as part of the Embedded Architectures and Hardware/Software Co-Design module at ESIEA.

The system combines custom VHDL hardware components with embedded C software running on a Nios II soft-core processor to detect obstacles and visualize their positions on a VGA display.

## Features

- Ultrasonic distance measurement using the HC-SR04 sensor.
- 180-degree servo-controlled scanning.
- Custom VHDL intellectual property (IP) cores.
- PWM-based servomotor control.
- Avalon-MM memory-mapped peripheral interfaces.
- Embedded C software running on Nios II.
- Real-time obstacle visualization on a VGA display.
- Polar-to-Cartesian coordinate conversion.
- Direct framebuffer access using RGB565 pixel encoding.
- Hardware simulation and validation using ModelSim.

## Technologies

| Category | Technologies |
|---|---|
| Programming language | C |
| Hardware description language | VHDL |
| Development board | DE1-SoC |
| FPGA | Cyclone V |
| Processor | Nios II |
| Communication bus | Avalon-MM |
| Sensor | HC-SR04 |
| Display | VGA, RGB565 |
| Development tools | Quartus Prime, Platform Designer, ModelSim, Nios II SBT |

## System Architecture

```text
HC-SR04 Ultrasonic Sensor
          |
Ultrasonic Measurement IP (VHDL)
          |
      Avalon-MM
          |
    Nios II Processor
          |
          +-- Servo Control IP (VHDL)
          |          |
          |       Servomotor
          |
          +-- Embedded C Application
                     |
                Framebuffer
                     |
                VGA Display
```

## Hardware Implementation

The hardware architecture integrates two custom peripheral components operating with a 50 MHz clock.

### Ultrasonic Measurement IP

- Generation of the sensor trigger signal.
- Measurement of the echo pulse duration.
- Clock-cycle counting.
- Conversion of echo duration into distance in centimeters.
- Avalon-MM interface for processor access.

### Servomotor Control IP

- PWM signal generation.
- Angle-dependent pulse-width configuration.
- Position control between 0 and 180 degrees.
- Avalon-MM write interface.

## Software Implementation

The embedded C application coordinates sensor acquisition, servo positioning and graphical visualization.

The software implements:

- Memory-mapped peripheral access through IORD and IOWR.
- Bidirectional angular scanning.
- Measurement validation.
- Direct framebuffer manipulation.
- RGB565 pixel encoding.
- Bresenham line drawing.
- Midpoint-based semicircle drawing.
- Polar-to-Cartesian coordinate conversion.
- Graphical representation of detected obstacles.

## Repository Structure

```text
FPGA-2D-Radar-System/
├── C/
│   └── telemetre.c
├── VHDL/
│   ├── DE1_SoC_Basic_Nios2_SOC.vhd
│   ├── IP_Servo_Avalon.vhd
│   ├── servomoteur.vhd
│   ├── telemetre_us_Avalon.vhd
│   └── telemetre_us_HC_SR04.vhd
├── Qsys/
│   ├── Char_Buf_Subsystem.qsys
│   ├── DE1_SoC_QSYS.qsys
│   └── VGA_Subsystem.qsys
├── DE1_SoC_ADC.qpf
├── DE1_SoC_ADC.qsf
└── README.md
```

## Technical Specifications

| Parameter | Value |
|---|---|
| FPGA clock frequency | 50 MHz |
| Angular scanning range | 0–180 degrees |
| Sensor measurement range | 2–400 cm |
| Trigger pulse duration | 10 µs |
| Framebuffer resolution | 320 × 240 pixels |
| Pixel format | RGB565 |

## Technical Challenges

- Designing and validating custom hardware IP cores.
- Integrating peripherals through Avalon-MM.
- Synchronizing sensor acquisition and servo control.
- Managing FPGA memory resource constraints.
- Resolving BSP generation and video driver issues.
- Implementing graphical visualization directly in embedded C.
- Integrating hardware and software components into a complete embedded system.

## Development and Validation

The hardware components were simulated using ModelSim before integration into the Nios II system through Platform Designer.

The project report documents component-level testing, FPGA implementation, sensor acquisition, servo control and final VGA visualization on the DE1-SoC development board.


**Anis BEN KHALIFA**

Engineering Student — Embedded Systems

ESIEA — Academic Year 2026–2027
