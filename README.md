# FPGA 2D radar

An ultrasonic scanning demonstrator developed during the hardware/software co-design module at ESIEA. Two custom VHDL peripherals handle distance measurement and servo positioning; a Nios II application draws the radar display on VGA.

## Design

The HC-SR04 measures distance while a servomotor sweeps from 0 to 180 degrees. Both peripherals connect to Nios II through Avalon-MM. The C application writes directly to a 320 × 240 RGB565 framebuffer and converts angle/distance pairs to screen coordinates.

| Source | Purpose |
| --- | --- |
| [telemetre_us_HC_SR04.vhd](VHDL/telemetre_us_HC_SR04.vhd) | Ultrasonic trigger and echo measurement |
| [telemetre_us_Avalon.vhd](VHDL/telemetre_us_Avalon.vhd) | Avalon-MM sensor interface |
| [servomoteur.vhd](VHDL/servomoteur.vhd) | Servo PWM |
| [IP_Servo_Avalon.vhd](VHDL/IP_Servo_Avalon.vhd) | Avalon-MM servo interface |
| [telemetre.c](C/telemetre.c) | Scanning, coordinate conversion and VGA drawing |

The design uses a 50 MHz clock. The application accepts measurements between 2 and 400 cm.

## Hardware and tools

- Terasic DE1-SoC (Cyclone V), HC-SR04, servo and VGA display
- Quartus Prime, Platform Designer, Nios II software tools and ModelSim

Open [DE1_SoC_ADC.qpf](DE1_SoC_ADC.qpf) in Quartus and inspect the [Platform Designer system](Qsys/DE1_SoC_QSYS.qsys). The C application needs a Nios II BSP generated for this system; the BSP is not included. The repository also contains a time-limited FPGA programming file.

## Validation

The hardware blocks were simulated with ModelSim before integration on the DE1-SoC board. The [project report](compte_rendue_radar_2d.pdf) describes the implementation and hardware tests.

Academic mini-project, ESIEA, 2026.
