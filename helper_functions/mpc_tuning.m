clear; clc
Tsim = 600; powertrain = 2; controller = 1; ADAS = 1;
params;

wy1_list = [0.05 0.2 0.5];      % speed tracking vs spacing
wdu_list = [0.5 1 3];           % jerk penalty
T = [];
for s = 1:3
    [tc, vc, tsw, lim_c] = gen_cycle(s, 3600, v0);
    for wy1 = wy1_list
        for wdu = wdu_list
            mpcobj.Weights.OutputVariables          = [wy1 1];
            mpcobj.Weights.ManipulatedVariablesRate = wdu;
            in = Simulink.SimulationInput("PACC_Tracker");
            in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
            in = in.setVariable("speed_limit_profile",      [tc(2:end)' lim_c(2:end)']);
            in = in.setVariable("mpcobj", mpcobj);
            in = in.setVariable("t_switch", tsw);
            in = in.setModelParameter("StopTime", string(Tsim));
            out = sim(in);
            d = out.simout.Data; t = out.simout.Time; ok = t > 5;
            mv = d(:,4) > 2 & ok;
            stopped = d(:,4) < 0.05 & ok;
            fuel = d(end,11) - d(1,11);
            T = [T; table(s, wy1, wdu, t(end), min(d(ok,7)), median(d(mv,7)./d(mv,4)), ...
                 median(d(stopped,7)), fuel, std(diff(d(:,6))/0.01), ...
                 'VariableNames', ["seed","wy1","wdu","t_end","min_gap","median_timegap","standstill_gap","fuel_g","jerk_std"])];
            fprintf("%d  %.2f  %.1f  %.0f  %.2f  %.2f  %.2f  %.0f  %.1f\n", T{end,:});
        end
    end
end
writetable(T, "mpc_weight_sweep.csv");

%%
clear; clc
Tsim = 600; powertrain = 2; controller = 1; ADAS = 1;
params;

wy1 = 0.2;      % speed tracking vs spacing
wdu = 1;           % jerk penalty
wu_list = [0, 0.1, 0.5, 2];
T = [];
for s = 1:3
    [tc, vc, tsw, lim_c] = gen_cycle(s, 3600, v0);
        for wu = wu_list
            mpcobj.Weights.ManipulatedVariables    = wu;
            mpcobj.Weights.OutputVariables          = [wy1 1];
            mpcobj.Weights.ManipulatedVariablesRate = wdu;
            in = Simulink.SimulationInput("PACC_Tracker");
            in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
            in = in.setVariable("speed_limit_profile",      [tc(2:end)' lim_c(2:end)']);
            in = in.setVariable("mpcobj", mpcobj);
            in = in.setVariable("t_switch", tsw);
            in = in.setModelParameter("StopTime", string(Tsim));
            out = sim(in);
            d = out.simout.Data; t = out.simout.Time; ok = t > 5;
            mv = d(:,4) > 2 & ok;
            stopped = d(:,4) < 0.05 & ok;
            fuel = d(end,11) - d(1,11);
            T = [T; table(s, wy1, wdu, wu, t(end), min(d(ok,7)), median(d(mv,7)./d(mv,4)), ...
                 median(d(stopped,7)), fuel, std(diff(d(:,6))/0.01), ...
                 'VariableNames', ["seed","wy1","wdu", "wu", "t_end","min_gap","median_timegap","standstill_gap","fuel_g","jerk_std"])];
            fprintf("%d  %.2f  %.1f %.1f  %.0f  %.2f  %.2f  %.2f  %.0f  %.1f\n", T{end,:});
        end
end
writetable(T, "mpc_wu_sweep.csv");