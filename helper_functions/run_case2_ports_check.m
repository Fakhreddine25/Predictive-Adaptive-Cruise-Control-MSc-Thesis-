% 20 s sanity check in normal mode: is the gap reaching the Decision Layer?
% Column 7 must start at the initial bumper gap (18.5 m), not at 0.
clear; clc
Tsim = 3600; powertrain = 2; params;
[tc, vc, tsw, lim_c] = gen_cycle(1, Tsim, v0);

for en = [0 1]
    in = Simulink.SimulationInput("PACC_Tracker_override");
    in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
    in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
    in = in.setVariable("controller", 2);
    in = in.setVariable("powertrain", powertrain);
    in = in.setVariable("t_switch", tsw);
    tk_run = tk;  tk_run.enable = en;  in = in.setVariable("tk", tk_run);
    in = in.setModelParameter("StopTime", "20", "SimulationMode", "normal");
    out = sim(in);
    d = out.simout.Data;  t = out.simout.Time;
    true_gap = d(end,1) - d(end,2) - 4.5;
    fprintf("tk.enable=%d: t_end %5.2f s  stop=%s\n", en, t(end), ...
        string(out.SimulationMetadata.ExecutionInfo.StopEvent));
    fprintf("   col7 start %.3f (must be 18.500)   end %.3f   true gap %.3f\n", ...
        d(1,7), d(end,7), true_gap);
    if abs(d(1,7) - 18.5) < 0.01 && abs(d(end,7) - true_gap) < 0.05
        fprintf("   PASS\n");
    else
        fprintf(2, "   FAIL: the Decision Layer is not receiving the gap - check the outport numbers\n");
    end
end
