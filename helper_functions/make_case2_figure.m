
clear; clc
outdir = "C:\Users\karee\Desktop\Thesis\Figures\results";
if ~exist(outdir, "dir"), mkdir(outdir); end

Tsim = 3600; powertrain = 2; params;
seed = 1;
[tc, vc, tsw, lim_c, hz] = gen_cycle(seed, Tsim, v0);
t_haz  = min(hz(hz > tsw));
t_stop = t_haz + 40;                      % just past the event
fprintf("seed %d: distraction %.1f s, hazard %.0f s\n", seed, tsw, t_haz);

D = struct();
for k = 1:2                                % 1 = no assistance, 2 = VTG takeover
    in = Simulink.SimulationInput("PACC_Tracker_override");
    in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
    in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
    in = in.setVariable("controller", 2);   % VTG
    in = in.setVariable("powertrain", powertrain);
    in = in.setVariable("t_switch", tsw);
    tk_run = tk;  tk_run.enable = k - 1;
    in = in.setVariable("tk", tk_run);
    in = in.setModelParameter("StopTime", string(t_stop));
    o = sim(in);
    D(k).t = o.simout.Time;  D(k).d = o.simout.Data;
    fprintf("run %d done, t_end %.1f s\n", k, D(k).t(end));
end

plot_case2_figure;     
