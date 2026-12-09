
# AI-Based Early Detection of Loose Electrical Connections

## Project Overview

An embedded electrical condition monitoring prototype
designed to identify signal variations associated with
loose electrical connections using ESP32 hardware,
statistical signal processing and machine learning.

The project investigates the potential of intelligent
monitoring systems for predictive maintenance and
electrical fault detection.

## Engineering Objectives

- Develop an embedded electrical monitoring prototype.
- Acquire analogue electrical measurements using ESP32.
- Implement bidirectional UART communication.
- Extract statistical features from electrical signals.
- Classify electrical connection conditions.
- Provide visual and audible fault alerts.
- Evaluate performance through laboratory testing.

## System Architecture

```mermaid
flowchart TD
    A[Electrical Test Circuit] --> B[Voltage Divider]
    B --> C[ESP32 ADC]
    C -->|UART 115200 Baud| D[MATLAB]
    D --> E[Feature Extraction]
    E --> F[Threshold and ML Classification]
    F -->|Fault Status| G[ESP32 Alert Control]
    G --> H[LED Indicators]
    G --> I[Buzzer]
```

## Hardware Components

| Component | Function |
|---|---|
| ESP32 DevKit | Embedded processing and ADC acquisition |
| 100 kOhm resistor | Voltage divider |
| 10 kOhm resistor | Voltage divider |
| Terminal block | Controlled connection testing |
| 30 V DC power supply | Laboratory test supply |
| Green LED | Normal condition |
| Yellow LED | Moderate fault indication |
| Red LED | Severe fault or signal loss |
| Buzzer | Audible warning |
| Breadboard and jumper wires | Circuit prototyping |

## Hardware Pin Configuration

| Component | ESP32 GPIO |
|---|---|
| Analogue input | GPIO 35 |
| Green LED | GPIO 18 |
| Yellow LED | GPIO 19 |
| Red LED | GPIO 21 |
| Buzzer | GPIO 22 |

## Technologies Used

- Embedded C/C++
- ESP32 microcontroller
- Arduino IDE
- MATLAB
- UART serial communication
- Analogue-to-Digital Conversion (ADC)
- Statistical signal processing
- Machine learning
- Hardware-software integration

## Signal Acquisition and Processing

The ESP32 acquires analogue measurements and transmits
ADC values to MATLAB through a serial connection
configured at 115200 baud.

Each feature vector is generated from a window of
300 valid ADC measurements.

The following statistical features are extracted:

| Feature | Purpose |
|---|---|
| RMS | Measures overall signal magnitude |
| Standard deviation | Measures signal variability |
| Peak amplitude | Identifies maximum signal magnitude |

These features are used as inputs to the fault
classification system.

## Machine Learning

The system distinguishes three electrical connection
conditions:

- Class 0: Normal
- Class 1: Moderate fault
- Class 2: Severe fault

An additional threshold-based status detects low
signal magnitude and is treated separately from
the three machine learning classes.

The repository includes a reconstructed Random Forest
training implementation using MATLAB TreeBagger.

The reconstructed implementation uses:

- 50 decision trees
- 60% training data
- 40% testing data
- Stratified holdout partitioning
- Classification accuracy evaluation
- Confusion matrix visualisation
- Out-of-bag error analysis

These reconstruction settings have not been verified
against the original experimental training methodology.

## Fault Alert System

| Status | Condition | LED | Buzzer |
|---|---|---|---|
| 0 | Normal | Green | Off |
| 1 | Moderate fault | Yellow | 2000 Hz |
| 2 | Severe fault | Red | 3000 Hz |
| 3 | No signal | Red | 1500 Hz |

MATLAB transmits the detected status to the ESP32,
which maintains the corresponding alert output.

## Experimental Results

The original project reported a classification accuracy
of 95.83% across 48 evaluation samples.

This corresponds to 46 correct classifications out of
48, based on the reported evaluation figures.

The original training dataset and model training
script have not been recovered. Therefore, this
result has not been independently reproduced using
the reconstructed training implementation.

## Repository Structure

- firmware/
  - ESP32_Fault_Detection.ino
- MATLAB/
  - Data_Collection.m
  - Model_Training.m
  - Live_Fault_Detection.m
- README.md
- Original project images

## Source Code

- [ESP32 Firmware](firmware/ESP32_Fault_Detection.ino)
- [MATLAB Data Collection](MATLAB/Data_Collection.m)
- [MATLAB Model Training](MATLAB/Model_Training.m)
- [MATLAB Live Fault Detection](MATLAB/Live_Fault_Detection.m)

## Reproduction Instructions

### 1. Hardware Setup

Assemble the low-voltage test circuit and connect
the ESP32, voltage divider and alert indicators.

Verify that the ADC input remains within the
permitted voltage range.

### 2. Upload Firmware

Open ESP32_Fault_Detection.ino in Arduino IDE.

Select the appropriate ESP32 board and serial port,
then compile and upload the firmware.

### 3. Collect Data

Open Data_Collection.m in MATLAB.

Configure the correct serial port.

Collect labelled measurements for each of the three
fault conditions.

The script saves the extracted features and labels
to features.mat.

### 4. Train the Model

Run Model_Training.m using the collected dataset.

The script trains and evaluates the classifier
and generates fault_model_3class.mat.

MATLAB Statistics and Machine Learning Toolbox
is required.

### 5. Perform Live Testing

Run Live_Fault_Detection.m to acquire a measurement
window, extract features, evaluate the signal
condition and transmit the corresponding alert
command to the ESP32.

## Engineering Skills Demonstrated

- Embedded firmware development
- Microcontroller programming
- Analogue signal acquisition
- UART communication
- Electronic circuit prototyping
- Statistical feature extraction
- Machine learning integration
- Hardware-software integration
- Laboratory testing
- Fault monitoring and alert control

## Current Limitations

- Sampling frequency is not explicitly controlled.
- Serial reception can temporarily block acquisition.
- Live classification processes one window per execution.
- Alert outputs retain their previous state if MATLAB
  communication is interrupted.
- Original experimental accuracy has not been reproduced
  using the reconstructed training script.
- Independent testing across multiple experimental
  sessions is required to assess generalisation.

## Future Improvements

- Implement fixed-frequency ADC sampling.
- Introduce non-blocking serial communication.
- Implement continuous fault classification.
- Add communication timeout and fail-safe handling.
- Develop a dedicated PCB.
- Improve experimental validation and dataset diversity.
- Investigate on-device machine learning inference.

## Safety Notice

This project is a low-voltage academic research
prototype, not a certified electrical protection
device.

It must not be connected directly to mains electricity
or relied upon as a substitute for certified
electrical safety equipment.

## Author

**Gregory Oba**

BEng (Hons) Electronics & Computer Engineering

University of Northampton

[GitHub](https://github.com/obagregory)
