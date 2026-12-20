% Driving-cycle figure (Figure 2.1): velocity profile and speed zones of one
% seed of the current generator. No simulation needed.
clear; clc
outdir = "C:\Users\karee\Desktop\Thesis\Figures\results";
if ~exist(outdir, "dir"), mkdir(outdir); end

Tsim = 3600; v0 = 11.5; seed = 1;
addpath(fileparts(mfilename("fullpath")));
[t, v, tsw, lim, hz] = gen_cycle(seed, Tsim, v0);
k = t <= Tsim;

f = figure("Position",[100 100 900 550]);
tl = tiledlayout(2,1);

nexttile; hold on; grid on
plot(t(k), v(k)*3.6, "b", "LineWidth",0.8);
for h = hz, xline(h, "r--", "LineWidth",1.0); end
ylabel("leader speed [km/h]");
title(sprintf("Torino cycle, seed %d (red: emergency decelerations)", seed));

nexttile; hold on; grid on
stairs(t(k), lim(k)*3.6, "k", "LineWidth",1.0);
ylabel("speed limit [km/h]"); xlabel("time [s]"); ylim([0 80]);
title("Regulatory speed limit per zone, with anticipation ramps");

exportgraphics(f, fullfile(outdir,"driving_cycle.png"), "Resolution",200); close(f)
fprintf("driving_cycle.png written (hazards at %s s)\n", strjoin(compose("%.0f",hz)," "));
