# Slider-Crank Mechanism Kinematic Simulator 

## Overview
This repository contains a complete kinematic analysis and a real-time MATLAB simulator for a slider-crank mechanism (internal combustion engine piston kinematics). It evaluates exact analytical models for position, velocity, and acceleration, demonstrating the kinematic asymmetry caused by the connecting rod's finite length.

## Features
* **Real-Time Animation:** Live visualization of the mechanism's rotation using MATLAB's `drawnow` and `tiledlayout`.
* **Dynamic Dashboard:** Live tracking of the piston's instantaneous position, velocity, and acceleration.
* **Exact Analytical Math:** Calculations avoid standard approximations, computing exact derivatives for acceleration mapping.
* **Safety Checks:** Built-in geometric constraints (e.g., connecting rod length strictly greater than crank radius).

## Technologies Used
* **MATLAB:** For array computations, data visualization, and real-time plotting.
* **LaTeX:** For typesetting the rigorous mathematical derivations in the accompanying technical report.

## How to Run
1. Open the `src/Piston_simulation_script.m` file in MATLAB.
2. Run the script.
3. Enter the engine parameters in the Command Window when prompted (e.g., Crank Length = 0.0265 m, Conrod Length = 0.102 m, RPM = 12000).
4. Enjoy the dynamic visualization and real-time dashboard.

## Documentation
The exact mathematical derivations, including the use of the chain rule and the resulting acceleration asymmetry at Top Dead Center (TDC) and Bottom Dead Center (BDC), are fully documented in the `docs/Kinematic_analysis_and_simulation_of_a_slider_crank_mechanism.pdf` file.

---
*Developed by Alessio Nuzzolese as a personal engineering project to bridge theoretical mechanics with computational tools.*
