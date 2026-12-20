clear; clc
Tsim = 3600;
powertrain = 1;                 
params;                            
pt_name = ["EV","ICE"];
csvfile = "results_case2_" + pt_name(powertrain) + ".csv";

seeds = 1:5;
cfg = struct( ...
    "label",   {"NoADAS",       "VTG",  "MPC"}, ...
    "ctrl",    {"VTG",          "VTG",  "MPC"}, ...   
    "enable",  {0,              1,      1});
R = [];

for s = seeds
    [tc, vc, tsw, lim_c, hz] = gen_cycle(s, Tsim, v0);
    fprintf("seed %d: hazards [%s] s, distraction at %.1f s\n", s, strjoin(compose("%.0f",hz)," "), tsw);
    for c = cfg
        in = Simulink.SimulationInput("PACC_Tracker_override");
        in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
        in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
        in = in.setVariable("controller", 1 + double(c.ctrl == "VTG"));   % 1 = MPC, 2 = VTG
        in = in.setVariable("powertrain", powertrain);
        in = in.setVariable("t_switch", tsw);
        tk_run = tk;  tk_run.enable = c.enable;
        in = in.setVariable("tk", tk_run);
        in = in.setModelParameter("StopTime", string(Tsim));
        try
            out = sim(in);
            R = [R; calc_metrics_case2(out, c.label, s, powertrain, tsw)];
            fprintf("  %-6s  takeover +%5.1f s  min TTC after switch %.2f s  min gap %.2f m\n", ...
                c.label, R(end).takeover_delay, R(end).aft_min_TTC, R(end).aft_min_gap);
            writetable(struct2table(R), csvfile);
        catch err
            fprintf(2, "  seed %d  %-6s  FAILED: %s\n", s, c.label, err.message);
        end
    end
end
