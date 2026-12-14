<<<<<<< HEAD

# SMART ARDUINO RADAR SYSTEM

An Arduino-based radar detection system using an ultrasonic sensor and servo motor. The system detects nearby objects and displays their position and distance through a real-time radar interface built with Processing 4.

## Project Preview

![Smart Arduino Radar](/photo_2026-12-14_01-27-48.jpg)

## Project Overview

| Specification | Details |
|---|---|
| Project | Smart Arduino Radar System |
| Microcontroller | Arduino Uno |
| Ultrasonic Sensor | HC-SR04 |
| Servo Motor | SG90 |
| Detection Range | 20 cm |
| Visualization | Processing 4 |
| Communication | Serial |
| Baud Rate | 9600 |

## Components Required

- Arduino Uno
- HC-SR04 Ultrasonic Sensor
- SG90 Servo Motor
- Red LED
- Green LED
- 2 × 220Ω Resistors
- Active Buzzer
- Breadboard
- Jumper Wires
- External regulated 5V supply for servo (if needed)

## Hardware Connections

### 1. HC-SR04 Ultrasonic Sensor

| Sensor Pin | Arduino Uno |
|---|---|
| VCC | 5V |
| TRIG | D9 |
| ECHO | D10 |
| GND | GND |

### 2. Green LED

| LED Pin | Connection |
|---|---|
| Long Leg (+) | D4 through 220Ω resistor |
| Short Leg (-) | GND |

### 3. Red LED

| LED Pin | Connection |
|---|---|
| Long Leg (+) | D5 through 220Ω resistor |
| Short Leg (-) | GND |

### 4. Active Buzzer

| Buzzer Pin | Arduino Uno |
|---|---|
| Positive (+) | D3 |
| Negative (-) | GND |

For a 3-pin buzzer module:

| Buzzer Pin | Arduino Uno |
|---|---|
| S / IN | D3 |
| VCC / + | 5V |
| GND / - | GND |

### 5. SG90 Servo Motor

| Servo Wire | Arduino Uno |
|---|---|
| Brown / Black | GND |
| Red | External regulated 5V |
| Orange / Yellow | D6 |

**Important:** Connect the external power supply GND to Arduino GND.

## Complete Pin Configuration

| Component | Arduino Pin |
|---|---|
| HC-SR04 TRIG | D9 |
| HC-SR04 ECHO | D10 |
| Green LED | D4 |
| Red LED | D5 |
| Buzzer | D3 |
| Servo Signal | D6 |

## Breadboard Power Connections

| Arduino | Breadboard |
|---|---|
| 5V | Positive (+) rail |
| GND | Negative (-) rail |

All component grounds must share a common GND.

## Software Requirements

- Arduino IDE
- Processing 4
- Arduino Servo Library
- Processing Serial Library
=======
# Radar
>>>>>>> c995ecd3745a70397cda2c47b5a3f092a7d0d183
