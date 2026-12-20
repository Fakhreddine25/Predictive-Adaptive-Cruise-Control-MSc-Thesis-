% Phase 2 check: does the distracted driver actually degrade safety?
% Run AFTER wiring the distracted perception path, BEFORE adding the supervisor.
% The ADAS must stay disabled (static routing, ADAS = 0).
clear; clc
Tsim = 3600;
powertrain = 2;
params;
seed = 1;

[tc, vc, tsw, lim_c, hz] = gen_cycle(seed, Tsim, v0);
fprintf("seed %d: hazards [%s] s, distraction at %.1f s (hazard in %.1f s)\n", ...
    seed, strjoin(compose("%.0f",hz)," "), tsw, min(hz(hz>tsw)) - tsw);

in = Simulink.SimulationInput("PACC_Tracker_override");
in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
in = in.setVariable("ADAS", 0);
in = in.setVariable("controller", 2);
in = in.setVariable("powertrain", powertrain);
in = in.setVariable("t_switch", tsw);
in = in.setModelParameter("StopTime", string(Tsim));
out = sim(in);

M = calc_metrics_case2(out, "Distracted", seed, powertrain, tsw);

fprintf("\nbefore t_switch (must match the attentive Case 1 driver):\n");
ref = readtable("results_case1_ICE.csv", "TextType","string");
ref = ref(ref.label == "Human" & ref.seed == seed, :);
d = out.simout.Data;  t = out.simout.Time;
pre = t > 30 & t < tsw;
vF = d(:,4); vL = d(:,3); gapv = d(:,7);
ttc = inf(size(vF)); cl = vF > vL + 0.1; ttc(cl) = gapv(cl)./(vF(cl)-vL(cl));
fprintf("  min TTC before switch  %.3f s   (Case 1 whole run: %.3f s)\n", min(ttc(pre)), ref.min_TTC);
fprintf("  min gap before switch  %.3f m   (Case 1 whole run: %.3f m)\n", min(gapv(pre)), ref.min_gap);

fprintf("\nafter t_switch (distracted, no assistance):\n");
fprintf("  min TTC          %.3f s\n", M.dist_min_TTC);
fprintf("  min gap          %.3f m\n", M.dist_min_gap);
fprintf("  harshest 1 s     %.3f m/s^2\n", M.dist_min_accel);
fprintf("  collision        %d\n", M.crashed_after);
fprintf("  engage flag set  %d  (must be 0: the supervisor does not exist yet)\n", ~isnan(M.t_engage));

fprintf("\nverdict: ");
if M.dist_min_TTC < 0.8*ref.min_TTC || M.crashed_after
    fprintf("the distraction degrades safety as intended.\n");
else
    fprintf(2, "the distracted driver is not measurably worse - increase hm_d.tau_r.\n");
end

figure; tl = tiledlayout(2,1);
w = t > tsw - 30 & t < tsw + 150;
nexttile; plot(t(w), d(w,3)*3.6, "k--", t(w), d(w,4)*3.6, "b"); grid on
xline(tsw, "r"); ylabel("speed [km/h]"); legend("leader","follower");
title(tl, sprintf("Distracted driver, seed %d", seed));
nexttile; plot(t(w), d(w,7), "b"); grid on; xline(tsw, "r");
ylabel("gap [m]"); xlabel("time [s]");
