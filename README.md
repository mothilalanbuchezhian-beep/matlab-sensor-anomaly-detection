# Multi-Sensor Anomaly Detection in MATLAB

This project demonstrates anomaly detection on simulated multi-sensor time-series data using MATLAB. The system models normal sensor behavior, injects abnormal events, and detects anomalies using reconstruction-error-based thresholding.

## Project Overview

The project focuses on sensor-based anomaly detection for machine or vehicle-like systems. Simulated sensor signals include:

- Engine / ERS temperature or power signal
- Oil pressure signal
- Vibration signal

The workflow includes:

- Simulating normal multi-sensor time-series data
- Training an autoencoder model on normal sensor behavior
- Reconstructing normal and test data
- Computing reconstruction error
- Injecting anomalies such as overheating, oil pressure drop, and high vibration
- Detecting anomalies using statistical thresholds
- Comparing thresholding methods such as mean + 3 standard deviations and 95th percentile

## Files

- `firststd.m` - Main MATLAB script for multi-sensor anomaly detection using autoencoder reconstruction error and mean + 3*std thresholding
- `second95.m` - MATLAB script comparing mean + 3*std thresholding with 95th percentile thresholding
- `firststd pic.png` - Output/result plot showing detected anomalies
- `lstm model.docx` - Notes/code for LSTM autoencoder-based anomaly detection using sequence data

## Techniques Used

- MATLAB
- Time-series sensor data simulation
- Autoencoder-based anomaly detection
- LSTM autoencoder concept
- Reconstruction error analysis
- Statistical thresholding
- 95th percentile thresholding
- Sensor fault/anomaly simulation

## How to Run

Open MATLAB, set the current folder to this project directory, and run:

```matlab
firststd
```

To compare thresholding methods, run:

```matlab
second95
```

## Example Anomalies

The project injects example abnormal conditions such as:

- Engine overheating / ERS spike
- Oil pressure drop
- High vibration

These are detected by comparing reconstruction error against a learned threshold.

## Author

Mothilal Anbuchezhian
