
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


## Experimental Setup

The prototype was developed and evaluated in a controlled
low-voltage laboratory environment using an ESP32,
a 30 V DC bench power supply, a terminal block,
an oscilloscope and a breadboard-based monitoring circuit.

![Hardware Prototype](images/hardware_setup.jpg)

*Figure 1: Physical hardware prototype and laboratory test setup.*

## Hardware-Software Integration

The ESP32 acquires analogue measurements and communicates
with MATLAB through a 115200-baud serial connection.
MATLAB processes the measurements and returns classification
commands to the ESP32 for visual and audible alerts.

![ESP32 MATLAB Integration](images/esp32_matlab_integration.png)

*Figure 2: Arduino IDE and MATLAB during system development and testing.*

## Live Fault Detection Results

### Normal / Slight Fault

![Normal Condition](images/normal_condition.png)

*Figure 3: Signal measurements classified as normal or slight fault.*

### Moderate Fault

![Moderate Fault](images/moderate_fault.png)

*Figure 4: Increased signal variability associated with a moderate fault.*

### Severe Fault

![Severe Fault](images/severe_fault.png)

*Figure 5: Significant signal fluctuations and severe fault classification.*

### No Signal / Sensor Error

![No Signal](images/no_signal.png)

*Figure 6: Zero-valued ADC measurements triggering the no-signal status.*

## Statistical Feature Comparison

The following measurements were extracted from the
original MATLAB live testing screenshots.

| Condition | RMS | Standard Deviation | Peak |
|---|---:|---:|---:|
| Normal / Slight Fault | 3084.9 | 3.9 | 3093 |
| Moderate Fault | 3080.2 | 6.4 | 3089 |
| Severe Fault | 3071.8 | 12.8 | 3089 |
| No Signal | 0 | 0 | 0 |

All measurements are expressed in ADC counts.

The illustrated fault conditions demonstrate increasing
signal variability as fault severity increases.
These are individual experimental examples and do not
establish general performance across all fault conditions.

## Model Evaluation

The original three-class classification model achieved
a reported accuracy of **95.83%** across 48 evaluation samples.

![Confusion Matrix](images/confusion_matrix.png)

*Figure 7: Original MATLAB three-class confusion matrix.*

| Evaluation Metric | Result |
|---|---:|
| Total evaluation samples | 48 |
| Correct classifications | 46 |
| Incorrect classifications | 2 |
| Overall accuracy | 95.83% |
| Normal class recall | 95.83% |
| Moderate class recall | 100% |
| Severe class recall | 91.67% |

The original confusion matrix supports the reported
classification accuracy.

However, the original training dataset and training script
have not been recovered. The reconstructed training code
provided in this repository has not independently
reproduced these experimental results.


## Repository Structure


## Repository Structure

- firmware/
  - ESP32_Fault_Detection.ino
- MATLAB/
  - Data_Collection.m
  - Model_Training.m
  - Live_Fault_Detection.m
- images/
  - hardware_setup.jpg
  - esp32_matlab_integration.png
  - normal_condition.png
  - moderate_fault.png
  - severe_fault.png
  - no_signal.png
  - confusion_matrix.png
- README.md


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
