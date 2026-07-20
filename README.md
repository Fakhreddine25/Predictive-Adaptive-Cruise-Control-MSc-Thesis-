# Predictive-Adaptive-Cruise-Control-MSc-Thesis-

# Multi-Objective Adaptive Cruise Control (ACC) Simulation Framework

This repository contains the MATLAB/Simulink simulation framework for a multi-objective Adaptive Cruise Control (ACC) system. The system models a leader-follower vehicle platoon navigating a complex urban environment (Torino city driving cycle). It features a high-fidelity 4-DOF longitudinal vehicle model, dual-powertrain energy evaluation (EV and ICE), and a hybrid control architecture that executes emergency collision avoidance by overriding simulated human driver inputs.

## Repository Contents

*   **`Torino_PACC_Tracker.mlx`** (Torino_PACC_Tracker.m): The primary MATLAB script that initializes parameters, loads the driving cycle, runs the Simulink model, and plots the results.
*   **`velocity_tracker_model.slx`**: The core Simulink model containing the vehicle plants, controllers, and decision layers.
*   **`NMPCmodel.slx`**: Second version of the same Simulink model which utilizes an NMPC ACC controller as opposed to a Constant-Time-Gap (CTG) controller as in the velocity_tracker_model.slx.
*   **`torino_drive_cycle.mat`**: The custom urban driving cycle containing the reference velocity profile and randomized hazardous stops.
*   **`LUT_values.mat`**: Look-up table data containing vehicle parameters (engine maps, tire friction coefficients, gear ratios).
*   **`Hazardous_stop_profile_torino.m`** & **`FitSmoothSurfaceExample.m`**: Scripts to generate urban hazards and fit the GTPOWER engine efficiency maps.
<div align="center">

  ![Speed zones - Driving loop](images/speed_zones.png)
  
</div>
<div align="center">

  ![Hazardous Velocity Profile](images/Driving_cycle.png)
  
</div>

## Prerequisites
*   MATLAB & Simulink (R2024b or newer recommended)
*   Simulink Control Design 
*   Model Predictive Control Toolbox (for the Nonlinear MPC block)

## How to Run the Simulation

1.  Open the main MATLAB script (Torino_PACC_Tracker).
2.  **Select the Simulink file**: At the top of the script (dropdown), set the **nfile** variable for Velocity tracker model (CTG) or NMPC model (NMPC).
3.  **Select the Powertrain:** At the top of the script, set the `powertrain` variable to choose the vehicle type:
    ```matlab
    powertrain = 1; % Electric Vehicle (EV) - Evaluates State of Charge (SoC)
    % OR
    powertrain = 2; % Internal Combustion Engine (ICE) - Evaluates Fuel Consumption
    ```
4.  Run the script. It will automatically load the vehicle parameters, generate the required engine map (if ICE is selected), execute the Simulink model (`velocity_tracker_model.slx`, for example), and generate post-processing plots.

## Simulink Model Architecture

The simulation uses a dual-vehicle setup, evaluating the energy and control performance of the follower relative to the leader.

### 1. Lead Vehicle Tracker
The lead vehicle precisely tracks the input `torino_drive_cycle` using a baseline PID velocity tracker. The generated velocity and acceleration profiles serve as the environment the ego (follower) vehicle must react to.

### 2. Follower Vehicle & Decision Layer
The follower vehicle features a hybrid control architecture designed to test active safety:
*   **Human Driver Simulation (PID):** A standard controller that tracks the leader. To simulate varying levels of human driver distraction or sub-optimal driving, an "Attention Level" subsystem randomly injects negative velocity offsets (e.g., `-0.2`, `-0.7`) to artificially induce spacing errors.
*   **Automated Safety Controller (CTG/NMPC):** Runs in parallel with the human driver. It calculates optimal acceleration for collision avoidance and energy management.
*   **The Decision Layer:** A conditional switch mechanism monitors the absolute spacing error between the vehicles. If the distance drops below the critical safety threshold (`Ldes = 10` meters), the switch activates, overriding the human driver (`accPID`) and forcefully applying the automated emergency command (`accCTG` / `accNMPC`).

### 3. High-Fidelity Vehicle Dynamics (Ego Vehicle)
Instead of simplified linear models, the system employs a 4-Degree of Freedom (4-DOF) nonlinear longitudinal vehicle plant [The model is borrowed from the DASD (Driver Assistance System Design course at Politecnico di Torino). It continuously computes:
*   Engine & Clutch dynamics.
*   Gearbox state with dynamic gear shifting.
*   Differential and Wheel dynamics, including nonlinear tire slip and ABS interventions.
*   Resistant forces (aerodynamic drag, rolling resistance).

### 4. Energy Consumption Evaluation
Energy optimization is evaluated based on the chosen powertrain configuration:
*   **Fuel Consumption (ICE):** Uses a 2-D lookup table (`n-D T(u)`) representing a predictive combustion engine efficiency map. It takes real-time engine torque ($Te$) and engine speed ($\omega_e$) to calculate and integrate the fuel mass flow rate ($m_f$). [The fuel engine map is courtesy of GTPOWER]
*   **State of Charge (EV):** Calculates mechanical and electrical power demands. It accurately models battery depletion and accounts for regenerative braking efficiency (`eta_regen = 0.85`) during deceleration phases to recover the State of Charge (SoC).

## Simulation Outputs

Upon completion, the script automatically generates several figures to evaluate the controller's performance:
1.  **Trajectory & Velocity:** Compares the leader and follower speeds over the drive cycle.
2.  **Acceleration:** Shows control effort (bounded between physical limits).
3.  **Spacing Error ($\delta$):** Tracks the distance between vehicles, demonstrating the minimum spacing error during hazardous stops.
4.  **Attention Level:** Shows the randomized distraction states (1-3) injected into the human driver model.
5.  **CTG State:** A boolean output showing exactly when the Decision Layer took over to prevent a collision.
6.  **Energy Consumed:** Outputs a comparative graph of either SoC (%) or total Fuel Mass (g) used by both the leader and the follower.
<div align="center">

  ![Velocity Profile](images/velocity_prof.png)
  
</div>
<div align="center">

  ![Energy consumption](images/fuel_consumption.png)
  
</div>

## ACC Dynamic Animation

This repository also includes a standalone MATLAB script, `acc_animation.m`, used to generate a dynamic 2D animation of the two vehicles following each other. The script tracks the spatial relationship between the Follower (blue) and Leader (red) vehicles, providing a real-time visual overlay of the following simulation data:

*   **Elapsed Time:** The current simulation time in seconds.
*   **Longitudinal Distance:** The exact spacing between the vehicles in meters.
*   **Emergency Interventions:** A dynamic `EMERGENCY: ACC ENGAGED` text warning that triggers automatically when the distance drops below the critical 10-meter safety threshold.

<div align="center">

  ![ACC Dynamic Simulation Animation](images/ACC_animation.png)
  
</div>

