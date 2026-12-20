% Hazard-response figure for the results chapter: speed and gap of the three
% controllers through one emergency deceleration.
clear; clc
outdir = "C:\Users\karee\Desktop\Thesis\Figures\results";
if ~exist(outdir, "dir"), mkdir(outdir); end

Tsim = 3600; powertrain = 2; params;
seed = 1;
ctrls = ["Human","VTG","MPC"];
col   = [0.85 0.33 0.10; 0.00 0.45 0.74; 0.47 0.67 0.19];

[tc, vc, tsw, lim_c, hz] = gen_cycle(seed, Tsim, v0);
t_haz  = hz(2);                                   % second hazard of the cycle
t_stop = t_haz + 30;                              % stop shortly after it

D = struct();
for i = 1:3
    c = ctrls(i);
    in = Simulink.SimulationInput("PACC_Tracker");
    in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
    in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
    in = in.setVariable("ADAS", double(c ~= "Human"));
    in = in.setVariable("controller", 1 + double(c == "VTG"));
    in = in.setVariable("powertrain", powertrain);
    in = in.setVariable("t_switch", tsw);
    in = in.setModelParameter("StopTime", string(t_stop));
    o = sim(in);
    D(i).t = o.simout.Time;  D(i).d = o.simout.Data;
    fprintf("%s done\n", c);
end

t = D(1).t;  w = t > t_haz - 5 & t < t_haz + 25;
f = figure("Position",[100 100 900 700]);
tl = tiledlayout(3,1);
nexttile; hold on; grid on
plot(t(w), D(1).d(w,3)*3.6, "k--", "LineWidth",1.4);
for i = 1:3, plot(D(i).t(w), D(i).d(w,4)*3.6, "Color", col(i,:), "LineWidth",1.4); end
ylabel("speed [km/h]"); legend(["leader" ctrls], "Location","northeast")
nexttile; hold on; grid on
for i = 1:3, plot(D(i).t(w), D(i).d(w,7), "Color", col(i,:), "LineWidth",1.4); end
ylabel("gap [m]")
nexttile; hold on; grid on
for i = 1:3, plot(D(i).t(w), movmean(D(i).d(w,6),100), "Color", col(i,:), "LineWidth",1.4); end
yline(-6, "k:", "leader hazard"); ylabel("accel, 1 s mean [m/s^2]"); xlabel("time [s]")
title(tl, sprintf("Response to an emergency deceleration (seed %d)", seed));
exportgraphics(f, fullfile(outdir,"hazard_zoom.png"), "Resolution",200); close(f)
fprintf("hazard_zoom.png written to %s\n", outdir);
