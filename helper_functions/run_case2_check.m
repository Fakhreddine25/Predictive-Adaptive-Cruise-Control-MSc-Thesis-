
clear; clc
Tsim = 3600;
powertrain = 2;                    % ICE, to compare against results_case1_ICE.csv
params;
seed = 1;

[tc, vc, tsw, lim_c, hz] = gen_cycle(seed, Tsim, v0);
fprintf("seed %d: hazards [%s] s, distraction anchor at %.1f s\n", ...
    seed, strjoin(compose("%.0f",hz)," "), tsw);

in = Simulink.SimulationInput("PACC_Tracker_override");
in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
in = in.setVariable("ADAS", 0);            % human drives (static routing, as in Case 1)
in = in.setVariable("controller", 2);      % unused while ADAS = 0
in = in.setVariable("powertrain", powertrain);
in = in.setVariable("t_switch", tsw);
in = in.setModelParameter("StopTime", string(Tsim));
out = sim(in);

M = calc_metrics(out, "Human", seed, powertrain);

ref = readtable("results_case1_ICE.csv", "TextType","string");
ref = ref(ref.label == "Human" & ref.seed == seed, :);
vars = ["min_gap","min_TTC","min_accel_1s","median_timegap","PKE","fuel_F_L100km"];
fprintf("\n%-18s %12s %12s %10s\n", "metric", "override", "case 1", "diff");
ok = true;
for v = vars
    a = M.(v);  b = ref.(v);
    d = a - b;
    if abs(d) > 1e-6*max(1,abs(b)), ok = false; end
    fprintf("%-18s %12.5f %12.5f %10.2e\n", v, a, b, d);
end
if ok
    fprintf("\nPASS: the copied model reproduces Case 1 exactly.\n");
else
    fprintf(2, "\nFAIL: the copy differs from Case 1 - do not proceed to Phase 2.\n");
end
