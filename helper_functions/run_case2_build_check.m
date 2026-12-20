% 30 s run in NORMAL mode: skips the accelerator MEX build and reports the
% real error from the new blocks. Use only to diagnose build failures.
clear; clc
Tsim = 3600; powertrain = 2; params;
seed = 1;
[tc, vc, tsw, lim_c] = gen_cycle(seed, Tsim, v0);

in = Simulink.SimulationInput("PACC_Tracker_override");
in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
in = in.setVariable("controller", 2);
in = in.setVariable("powertrain", powertrain);
in = in.setVariable("t_switch", 10);            % early switch so the logic runs
in = in.setVariable("tk", tk);
in = in.setModelParameter("StopTime", "30", "SimulationMode", "normal");
out = sim(in);

d = out.simout.Data;  t = out.simout.Time;
fprintf("normal-mode run OK: t_end %.1f s, engage flag max %.0f\n", t(end), max(d(:,8)));
