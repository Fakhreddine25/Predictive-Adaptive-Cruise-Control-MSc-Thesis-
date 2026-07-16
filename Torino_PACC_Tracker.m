clc
clear all
close all
nfile = "velocity_tracker_model.slx";

%%
% Data Preparation
% (Vehicle Parameters, Velocity Profile, and Engine Fuel Efficiency Map)

powertrain = 1;
VehicleParameters
Hazardous_stop_profile_torino;
if powertrain == 2
    FitSmoothSurfaceExample                   % Produce an Engine Fuel Efficiency Map
end
eta_drive = 0.9;                              % Combined motor and inverter efficiency during acceleration
eta_regen = 0.85;                             % Efficiency of capturing kinetic energy during braking
P_aux = 400;                                  % Auxiliary power [W] (ECUs, sensors, HVAC etc..)
batt_capacity_kwh = 60;                       % Total battery capacity
E_batt_max = batt_capacity_kwh * 3600 * 1000; % Joule's conversion
SOC_init = 0.8;                               % Initial State of Charge
load("torino_drive_cycle.mat")
velocity_profile_leading = [time_vector(:,2:end)', v_smoothed_mps(:,2:end)'];
NMPC
%%
% CTG Tuning
lambda = 0.75;
time_gap = 7;

%%
% Simulation Parameters

% open(nfile)
Ts = 0.01;
Tsim = 3600;
Ldes = 10;
Lcritical = 5;
tau = 0.5;
%%
% VehicleParameters

load LUT_values.mat
n_vec = n_compact;
T_vec = T_compact;   % select the engine parameters
sigma_r = -0.2;
K_gain = -1200;
v0 = 25;             %initial speed [m/s]
omega0 = v0/Re;
Vdot0 = 0;
startingGear = 4;
n_shiftup = 500;
n_shiftdown = 200;
mu_vec = mu_dry;     % change to mu_wet to study performance on wet road
sigma_vec = sigma;
gear_vec = i_g;
%% ABS parameters

lower_acc = -80;
lower_slip = -0.17;
higher_acc = 500;
rise_rate = 50*Ts;
fall_rate = 35*Ts;
mean_acc = 50;
ABS_parameters = [lower_acc;lower_slip; higher_acc; mean_acc; rise_rate; fall_rate];
%%
% Simulate
out = sim(nfile);
x_ego = out.x_follower;
x_lead = out.x_leader;
tout = out.tout;
%%
% Output
x = out.simout.Data(:,1:2);
v = out.simout.Data(:,3:4);
acc = out.simout.Data(:,5:6);
delta = out.simout.Data(:,7);
CTGstate = out.simout.Data(:,8);
attnlvl = out.simout.Data(:,9);
energy_consumed = out.simout.Data(:,10:11);
time = out.simout.Time;
%%
% Post-processing

figure
plot(time,x)
hold on
grid on
legend("Lead Vehicle", "Following vehicle", location = "southeast")
title("Trajectory")
xlabel("Time [s]")
ylabel("Trajectory [m]")
figure
plot(time,v)
hold on
grid on
legend("Lead Vehicle", "Following vehicle", location = "northeast")
title("Velocity")
xlabel("Time [s]")
ylabel("Velocity [m/s]")
figure
plot(time,acc);
hold on
grid on
legend("Lead vehicle", "Following vehicle", Location="southeast")
title("Acceleration")
xlabel("Time [s]")
ylabel("Acceleration [m/s^2]")
figure
plot(time,delta)
hold on
grid on
legend("Following vehicle", location = "southeast")
title("Spacing error")
xlabel("Time [s]")
ylabel("\delta [m]")
min_delta = max(delta);
fprintf("Minimum spacing error: %.2f", min_delta)
figure
plot(time,attnlvl)
hold on
grid on
legend("Attention Level (1 - 3)")
title("Attention level of a human driver (1: Best - 3: Worst)")
xlabel("Time [s]")
ylabel("Attention Level")
ylim([0.9 3.2])
figure
plot(time, CTGstate)
hold on
grid on
legend("State")
title("Activation state of the CTG controller")
xlabel("Time [s]")
axis([0;Tsim;0;1.1]);
ylabel("State")
figure
if powertrain == 1
    plot(time,energy_consumed.*100)
else
    plot(time,energy_consumed)
end

hold on
grid on
legend("Lead Vehicle", "Following vehicle", location = "southeast")
if powertrain == 1
    title("State of Charge")
    ylabel("SoC [%]")
    xlabel("Time [s]")
else
    title("Fuel consumption")
    ylabel("m_f [g]")
    xlabel("Time [s]")
    mass_consumed_1 = max(energy_consumed(:,1));
    mass_consumed_2 = max(energy_consumed(:,2));
    fprintf("Consumed fuel for the leader vehicle: %.2f Kg", mass_consumed_1/1000);
    fprintf("Consumed fuel for the follower vehicle: %.2f Kg", mass_consumed_2/1000);
end
