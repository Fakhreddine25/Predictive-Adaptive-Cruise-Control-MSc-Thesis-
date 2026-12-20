clear; clc
Tsim = 3600;
powertrain = 1;                    % 2 = ICE, 1 = EV
params;                            % vehicle, MPC, VTG, Ts, v0, ...
pt_name = ["EV","ICE"];
csvfile = "results_case1_" + pt_name(powertrain) + ".csv";
seeds = 1:5;                       % test with 2 first, then increase
ctrls = ["Human", "VTG", "MPC"];
R = [];

for s = seeds
    [tc, vc, tsw, lim_c] = gen_cycle(s, Tsim, v0);
    for c = ctrls
        in = Simulink.SimulationInput("PACC_Tracker");
        in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
        in = in.setVariable("ADAS", double(c ~= "Human"));
        in = in.setVariable("controller", 1 + double(c == "VTG"));   % 1 = MPC, 2 = VTG
        in = in.setVariable("powertrain", powertrain);
        in = in.setVariable("t_switch", tsw);
        in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
        in = in.setModelParameter("StopTime", string(Tsim));
        try
            out = sim(in);
            R = [R; calc_metrics(out, c, s, powertrain)]; %#ok<AGROW>
            fprintf("seed %d  %-5s  t_end = %6.1f s  min gap = %.2f m\n", s, c, out.simout.Time(end), R(end).min_gap);
            writetable(struct2table(R), csvfile);
        catch err
            fprintf(2, "seed %d  %-5s  FAILED: %s\n", s, c, err.message);
        end
    end
end