# EV Battery Thermal Management System - Advanced Mechatronics Simulator

![MATLAB](https://img.shields.io/badge/MATLAB-R2022b%2B-blue.svg)
![Architecture](https://img.shields.io/badge/Architecture-MVC%20%7C%20OOP-success.svg)
![Control](https://img.shields.io/badge/Control_System-PID%20Closed--Loop-orange.svg)

## 📌 Project Overview
This project is a standalone, Object-Oriented mechatronic simulation of an Electric Vehicle (EV) Battery Thermal Management system. Engineered entirely in MATLAB (without relying on proprietary physics toolboxes like Simscape)[cite: 3], this software utilizes a custom-built time-domain physics engine to simulate component-level thermodynamics, sensor behavior, and actuator responses.

Originally developed as an academic subsystem, the codebase has been aggressively refactored to professional software engineering standards, utilizing a decoupled **Model-View-Controller (MVC)** architecture to separate the mathematical plant from the UI rendering thread.

## 🚀 Core Technical Features

* **Object-Oriented MVC Architecture:** The physics and thermodynamics are entirely encapsulated within an independent MATLAB class (`EVThermalPlant.m`). The App Designer UI acts strictly as a "View/Controller", ensuring a lag-free 20-fps asynchronous simulation loop[cite: 3].
* **Closed-Loop PID Control:** Features an autonomous control algorithm that dynamically adjusts the Brushless DC (BLDC) pump voltage to reach and maintain target temperature setpoints with zero steady-state error.
* **Dynamic Thermal Plant:** Simulates both Joule heating ($I^2R$ internal resistance losses during drive cycles) and adiabatic convective cooling via Newton's Law of Cooling.
* **Component-Level Mathematical Modeling:** 
  * **Sensor:** NTC thermistor modeled using the $\beta$-parameter Steinhart-Hart equation.
  * **Actuator:** BLDC pump modeled with an explicitly defined 1.5V mechanical deadband to simulate rotor inertia and static friction[cite: 3].
* **Real-Time 3D Visualisation Engine:** Procedurally generates a 90-cell 18650 Li-ion array interwoven with a mathematically corrugated cooling ribbon. Includes an auto-scaling X-Ray vehicle chassis overlay[cite: 3].

---

## 📁 Repository Structure

* `Group8_BatteryThermal_Mechanic.mlapp` — The main App Designer UI / Controller file[cite: 3].
* `EVThermalPlant.m` — The OOP physics and thermodynamics engine.
* `body.stl` — Tesla Model S chassis mesh (required for full context 3D render)[cite: 3].
* `README.md` — Project documentation.

---

## ⚙️ Installation & How to Run

1. **Prerequisites:** Ensure MATLAB R2022b or later is installed[cite: 3]. No additional paid toolboxes (e.g., Simulink, Simscape) are required[cite: 3].
2. **Environment Setup:** Download the repository and ensure all files (specifically `body.stl` and `EVThermalPlant.m`) are placed in the SAME working directory[cite: 3].
3. **Execution:** 
   * Navigate to the folder in the MATLAB Current Folder panel[cite: 3].
   * Double-click `Group8_BatteryThermal_Mechanic.mlapp` and click the green **Run** button in App Designer[cite: 3].
   * *Note: Allow 3-5 seconds on the first launch for the 3D visualization engine to fully render the thousands of procedural polygons*[cite: 3].

### ⚠️ External File Fallback (`body.stl`)
The 3D engine attempts to load `body.stl` to render the translucent vehicle chassis[cite: 3]. If the file is missing from the working directory, the app's custom error-handling will automatically fall back to a procedurally generated wireframe sedan[cite: 3]. All physics, graphs, and thermodynamic simulations remain 100% functional[cite: 3].

---

## 🎮 Usage Guide

The simulation dashboard provides the following interactive controls[cite: 3]:

1. **System Mode Toggle (Auto/Manual):** Switch between manual override and autonomous PID control.
2. **Battery Temp / Drive Cycle Load:** In manual mode, inject heat directly into the system (-20°C to 120°C)[cite: 3]. The 3D cell array dynamically shifts from deep blue (cool) to bright red (hot)[cite: 3].
3. **Coolant Pump Override (0 to 12 V):** Manually command the BLDC coolant pump[cite: 3]. Fluid particle animations mapped to the 3D cooling ribbon speed up proportionally to the fluid flow rate[cite: 3].
4. **Embedded MCU ADC Selection:** Toggle the simulated onboard microcontroller ADC resolution (10-bit, 12-bit, or 16-bit) to watch the digital temperature resolution metric update in real-time based on the current NTC sensitivity[cite: 3].

*Note: The system enforces a 0.8-second mechanical delay between actuator input and fluid response to accurately simulate physical motor spin-up latency*[cite: 3].

---

## 👨‍💻 Developer
**Samuel Abolarinwa**
Mechatronics Engineering | Robotics | Software Architecture