%% 600s cycle 
clear; clc
Tsim = 600; powertrain = 2; controller = 2; ADAS = 1;
params;
lambdas = 0.8;
seeds = 1:3;
T = [];
for s = seeds
    [tc, vc, tsw] = gen_cycle(s, 3600, v0);
    for lam = lambdas
        vtg.lambda = lam;
        in = Simulink.SimulationInput("PACC_Tracker");
        in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
        in = in.setVariable("vtg", vtg);
        in = in.setVariable("t_switch", tsw);
        in = in.setModelParameter("StopTime", string(Tsim));
        out = sim(in);
        d = out.simout.Data; t = out.simout.Time;
        mv = d(:,4) > 2 & t > 20;
        th = d(mv,7)./d(mv,4);
        stopped = d(:,4) < 0.05 & t > 20;
        T = [T; table(s, lam, t(end), min(d(t>5,7)), median(th), ...
             median(d(stopped,7)), std(diff(d(:,6))/0.01), ...
             'VariableNames', ["seed","lambda","t_end","min_gap","median_timegap","standstill_gap","jerk_std"])];
        disp(T(end,:))
    end
end
writetable(T, "vtg_lambda_sweep.csv");


%% FULL CYCLE

clear; clc
Tsim = 3600; powertrain = 2; controller = 2; ADAS = 1;
params;
T = [];
for s = 1:3
    [tc, vc, tsw] = gen_cycle(s, Tsim, v0);
    for lam = [0.8 1.2]
        vtg.lambda = lam;
        in = Simulink.SimulationInput("PACC_Tracker");
        in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
        in = in.setVariable("vtg", vtg);
        in = in.setVariable("t_switch", tsw);
        in = in.setModelParameter("StopTime", string(Tsim));
        out = sim(in);
        d = out.simout.Data; t = out.simout.Time;
        ok = t > 5;
        ttc = inf(size(d,1),1);
        closing = d(:,4) > d(:,3) + 0.1;
        ttc(closing) = d(closing,7)./(d(closing,4) - d(closing,3));
        T = [T; table(s, lam, t(end), min(d(ok,7)), min(ttc(ok)), min(d(ok,6)), ...
             'VariableNames', ["seed","lambda","t_end","min_gap","min_TTC","min_accel"])];
        fprintf("%d  %.1f  %.0f  %.2f  %.2f  %.2f\n", T{end,:});
    end
end
writetable(T, "vtg_lambda_fullcycle.csv");