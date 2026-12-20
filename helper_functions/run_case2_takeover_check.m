
clear; clc
Tsim = 3600;
powertrain = 2;
params;
seed = 1;

[tc, vc, tsw, lim_c, hz] = gen_cycle(seed, Tsim, v0);
fprintf("seed %d: distraction at %.1f s, hazard at %.0f s\n", seed, tsw, min(hz(hz>tsw)));

R = [];  OUT = {};
for en = [0 1]
    in = Simulink.SimulationInput("PACC_Tracker_override");
    in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
    in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
    in = in.setVariable("controller", 2);           % 2 = VTG
    in = in.setVariable("powertrain", powertrain);
    in = in.setVariable("t_switch", tsw);
    tk_run = tk;  tk_run.enable = en;
    in = in.setVariable("tk", tk_run);
    in = in.setModelParameter("StopTime", string(Tsim));
    out = sim(in);
    lbl = "NoADAS";  if en, lbl = "VTG"; end
    M = calc_metrics_case2(out, lbl, seed, powertrain, tsw);
    R = [R; M]; 
    OUT{end+1} = out; 
    fprintf("\n%s:\n", lbl);
    fprintf("  t_end            %.1f s   crashed %d\n", M.t_end, M.crashed);
    fprintf("  takeover delay   %.2f s  (engage at %.1f s)\n", M.takeover_delay, M.t_engage);
    fprintf("  distracted phase: min TTC %.3f s  min gap %.2f m\n", M.dist_min_TTC, M.dist_min_gap);
    fprintf("  after takeover  : min TTC %.3f s  min accel %.2f m/s^2  max gap %.1f m\n", ...
        M.post_min_TTC, M.post_min_accel, M.post_max_gap);
end

% handover transient: acceleration around the engagement instant
k = find(~isnan([R.t_engage]), 1);          % the run in which the ADAS engaged, if any
if isempty(k)
    fprintf("\nno takeover in this run - nothing to plot\n");
    return
end
o = OUT{k};  d = o.simout.Data;  t = o.simout.Time;
te = R(k).t_engage;
if ~isnan(te)
    w  = t > te - 5 & t < te + 15;
    j  = find(t >= te, 1);
    da = abs(d(j+1,6) - d(j-1,6));
    fprintf("\nacceleration step at engagement: %.3f m/s^2 ", da);
    if da < 0.5, fprintf("(bumpless)\n"); else, fprintf(2, "(NOT bumpless - check the MPC mv input)\n"); end

    figure; tl = tiledlayout(3,1);
    nexttile; plot(t(w), d(w,3)*3.6, "k--", t(w), d(w,4)*3.6, "b"); grid on
    xline(te,"r"); xline(tsw,"m"); ylabel("speed [km/h]"); legend("leader","follower")
    nexttile; plot(t(w), d(w,7), "b"); grid on; xline(te,"r"); ylabel("gap [m]")
    nexttile; plot(t(w), d(w,6), "b"); grid on; xline(te,"r")
    ylabel("accel [m/s^2]"); xlabel("time [s]")
    title(tl, sprintf("Takeover, seed %d (magenta = distraction, red = engage)", seed));
end
