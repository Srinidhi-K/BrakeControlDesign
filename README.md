# Brake Control Design

## Overview
This repository implements brake control for a first-order plant with time delay. The main script `BrakeControl.m` runs the workflows and calls helper functions. The Simulink model `BrakeControlDesign.slx` implements the plant and controllers using Pade approximation and a Smith Predictor to handle the time delay.

Controllers implemented:
- P controller (with Pade approximation)
- PI controller (with Pade approximation)
- Smith Predictor variants for both P and PI

Actuator limits and design requirements:
- Actuator input is monitored and clamped to be less than 10 V
- Settling time: < 0.8 s
- Peak overshoot: < 10%

## Files
- `BrakeControl.m` - Main MATLAB script that runs the design and simulations.
- `BrakeControlDesign.slx` - Simulink model for the first-order system with delay, Pade approx, and Smith Predictor.
- `dispRouthComputation.m`, `routhComputationPreProcessing.m`, `routh_hurwitz.m` - Routh–Hurwitz related helpers.
- `padeCltf.m`, `smithCltf.m`, `tf_to_sym.m` - Transfer-function / Pade / Smith helper utilities.
- `ControlSystemDesigner/` - Contains saved controller `.mat` files (P and PI designs for Pade and Smith approaches).

There is also a PowerPoint presentation in the project (PowerPoint file) that contains a detailed problem description and design explanation.

## Usage
1. Open MATLAB and set the project folder to this repository.
2. Open the Simulink model: open `BrakeControlDesign.slx` to inspect the plant and controller blocks.
3. Run the main script from the MATLAB command window:

```matlab
run('BrakeControl.m')
% or simply:
BrakeControl
```

The script will simulate the closed-loop responses for the P and PI controllers (both Pade and Smith Predictor approaches) and verify the actuator limits and performance metrics.

## Notes
- The design enforces actuator saturation at 10 V - check simulation scopes/logs for actuator signals.
- Design performance targets are settling time < 0.8 s and peak overshoot < 10%.
- If you modify controller gains or model parameters, re-run `BrakeControl.m` to regenerate results and saved controller files in `ControlSystemDesigner/`.

