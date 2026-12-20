%% Single full-cycle run: one controller, one seed, 3600 s
clear; clc
addpath(fullfile(pwd, "helper_functions"))

%% Choose
ctrl = "Human";          % "Human", "VTG" or "MPC"
seed = 1;

%% Setup
Tsim = 600;
powertrain = 2;        % 2 = ICE, 1 = EV
params;
[tc, vc, tsw, lim_c] = gen_cycle(seed, Tsim, v0);

in = Simulink.SimulationInput("PACC_Tracker");
in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
in = in.setVariable("speed_limit_profile",      [tc(2:end)' lim_c(2:end)']);
in = in.setVariable("ADAS",       double(ctrl ~= "Human"));
in = in.setVariable("controller", 1 + double(ctrl == "VTG"));   % 1 = MPC, 2 = VTG
in = in.setVariable("powertrain", powertrain);
in = in.setVariable("t_switch",   tsw);
in = in.setModelParameter("StopTime", string(Tsim));

%% Simulate
tic; out = sim(in); fprintf("Simulation time: %.0f s\n\n", toc);

%% Metrics
M = calc_metrics(out, ctrl, seed, powertrain);
fprintf("Controller %s, seed %d\n", ctrl, seed);
fprintf("  completed        : %s (t_end = %.0f s)\n", string(M.t_end >= Tsim - 0.1), M.t_end);
fprintf("  min gap          : %.2f m  (at t = %.0f s, v = %.2f m/s)\n", M.min_gap, M.t_min_gap, M.vF_at_min_gap);
fprintf("  min TTC          : %.2f s\n", M.min_TTC);
fprintf("  median time gap  : %.2f s\n", M.median_timegap);
fprintf("  standstill gap   : %.2f m\n", M.standstill_gap);
fprintf("  time THW < 1 s   : %.1f %%\n", 100*M.frac_THW_lt1);
fprintf("  min accel (1 s)  : %.2f m/s^2\n", M.min_accel_1s);
fprintf("  decel p95        : %.2f m/s^2\n", M.decel_p95);
if powertrain == 2
    fprintf("  fuel leader      : %.1f g  (%.2f L/100 km)\n", M.fuel_L_g, M.fuel_L_L100km);
    fprintf("  fuel follower    : %.1f g  (%.2f L/100 km)  -> %+.2f %% vs leader\n", ...
            M.fuel_F_g, M.fuel_F_L100km, M.energy_delta_pct);
else
    fprintf("  energy leader    : %.2f kWh/100 km\n", M.E_L_kWh100km);
    fprintf("  energy follower  : %.2f kWh/100 km  -> %+.2f %% vs leader\n", ...
            M.E_F_kWh100km, M.energy_delta_pct);
end

%% Plots
d = out.simout.Data;  tt = out.simout.Time;
vL = d(:,3);  vF = d(:,4);  gap = d(:,7);
aF_est = movmean([0; diff(vF)]/(tt(2)-tt(1)), 50);          % follower accel from speed (no chatter)
if ctrl == "VTG",       h_pol = vtg.h0;  s_pol = vtg.s0;
elseif ctrl == "MPC",   h_pol = mpc_h;   s_pol = mpc_s0;
else,                   h_pol = hm.T;    s_pol = hm.s0;      % Human (IDM)
end

figure("Name", ctrl + " seed " + seed)
tl = tiledlayout(4,1, "TileSpacing","compact");  title(tl, ctrl + ", seed " + seed)

nexttile; plot(tt, vL, "k--", tt, vF, "b"); grid on
ylabel("speed [m/s]"); legend("leader", "follower", "Location","best")

nexttile; plot(tt, gap, "b"); hold on; grid on
if ~isnan(h_pol), plot(tt, s_pol + h_pol*vF, "r:"); legend("gap", "policy s_0 + h v", "Location","best"); end
ylabel("gap [m]")

nexttile; plot(tt, aF_est, "b"); grid on; ylabel("accel [m/s^2]")

nexttile; plot(tt, d(:,10) - d(1,10), "k--", tt, d(:,11) - d(1,11), "b"); grid on
ylabel(ifelse_label(powertrain)); xlabel("time [s]"); legend("leader", "follower", "Location","best")

function s = ifelse_label(pt)
    if pt == 2, s = "fuel used [g]"; else, s = "\DeltaSoC [-]"; end
end