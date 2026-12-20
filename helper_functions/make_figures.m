function make_figures(outdir, run_hazard)
% Figures for the results chapter, written as PNG into outdir

if nargin < 1 || outdir == "", outdir = fullfile(pwd, "Figures", "results"); end
if nargin < 2, run_hazard = false; end
if ~exist(outdir, "dir"), mkdir(outdir); end

ICE = readtable("results_case1_ICE.csv", "TextType","string");
EV  = readtable("results_case1_EV.csv",  "TextType","string");
ctrls = ["Human","VTG","MPC"];
col   = [0.85 0.33 0.10; 0.00 0.45 0.74; 0.47 0.67 0.19];

%% 1. Safety bars: min TTC and harshest 1 s braking
f = figure("Position",[100 100 900 350]);
subplot(1,2,1); hold on; grid on
for i = 1:3
    x = ICE.min_TTC(ICE.label == ctrls(i));
    bar(i, mean(x), "FaceColor", col(i,:));
    errorbar(i, mean(x), std(x), "k", "LineStyle","none", "LineWidth",1.2);
    plot(i + 0.22*ones(size(x)), x, "k.", "MarkerSize",8);
end
yline(1.5, "r--", "critical"); set(gca,"XTick",1:3,"XTickLabel",ctrls);
ylabel("minimum TTC [s]"); title("Time to collision")

subplot(1,2,2); hold on; grid on
for i = 1:3
    x = ICE.min_accel_1s(ICE.label == ctrls(i));
    bar(i, mean(x), "FaceColor", col(i,:));
    errorbar(i, mean(x), std(x), "k", "LineStyle","none", "LineWidth",1.2);
    plot(i + 0.22*ones(size(x)), x, "k.", "MarkerSize",8);
end
yline(-6, "r--", "leader hazard"); set(gca,"XTick",1:3,"XTickLabel",ctrls);
ylabel("harshest 1 s acceleration [m/s^2]"); title("Braking severity")
exportgraphics(f, fullfile(outdir,"safety_bars.png"), "Resolution",200); close(f)

%% 2. Energy bars: paired difference vs the human of the same seed
f = figure("Position",[100 100 900 350]);
for p = 1:2
    if p == 1, T = ICE; v = "fuel_F_L100km"; ttl = "ICE (fuel)";
    else,      T = EV;  v = "E_F_kWh100km";  ttl = "EV (battery energy)"; end
    H = sortrows(T(T.label=="Human",:), "seed");
    subplot(1,2,p); hold on; grid on
    for i = 2:3
        A = sortrows(T(T.label==ctrls(i),:), "seed");
        d = 100*(A.(v) - H.(v)) ./ H.(v);
        bar(i-1, mean(d), "FaceColor", col(i,:));
        errorbar(i-1, mean(d), std(d), "k", "LineStyle","none", "LineWidth",1.2);
        plot((i-1) + 0.22*ones(size(d)), d, "k.", "MarkerSize",8);
    end
    yline(0, "k-"); set(gca,"XTick",1:2,"XTickLabel",ctrls(2:3)); xlim([0.4 2.6])
    ylabel("energy vs human driver [%]"); title(ttl)
end
exportgraphics(f, fullfile(outdir,"energy_bars.png"), "Resolution",200); close(f)

%% 3. Gear-shift sensitivity (archived runs with the speed-only shift schedule)
old = "results_case1.csv";
if isfile(old)
    O = readtable(old, "TextType","string");
    f = figure("Position",[100 100 500 350]); hold on; grid on
    lbl = ["speed-only","throttle-dep."];
    for k = 1:2
        if k == 1, T = O; else, T = ICE; end
        H = sortrows(T(T.label=="Human",:), "seed");
        for i = 2:3
            A = sortrows(T(T.label==ctrls(i),:), "seed");
            d = 100*(A.fuel_F_L100km - H.fuel_F_L100km) ./ H.fuel_F_L100km;
            bar((k-1)*3 + i - 1, mean(d), "FaceColor", col(i,:));
            errorbar((k-1)*3 + i - 1, mean(d), std(d), "k", "LineStyle","none");
        end
    end
    yline(0, "k-"); set(gca,"XTick",[1.5 4.5],"XTickLabel",lbl);
    ylabel("fuel vs human driver [%]"); title("Gear-shift schedule (VTG left, MPC right)")
    exportgraphics(f, fullfile(outdir,"shift_sensitivity.png"), "Resolution",200); close(f)
else
    fprintf("  (%s not found - shift_sensitivity.png skipped)\n", old);
end

%% 3b. Case 2: safety after the distraction onset
if isfile("results_case2_ICE.csv")
    C2 = readtable("results_case2_ICE.csv", "TextType","string");
    cfg = ["NoADAS","VTG","MPC"];
    ccol = [0.85 0.33 0.10; 0.00 0.45 0.74; 0.47 0.67 0.19];
    f = figure("Position",[100 100 900 350]);
    subplot(1,2,1); hold on; grid on
    for i = 1:3
        x = C2.aft_min_gap(C2.label == cfg(i));
        bar(i, mean(x), "FaceColor", ccol(i,:));
        errorbar(i, mean(x), std(x), "k", "LineStyle","none", "LineWidth",1.2);
        plot(i + 0.22*ones(size(x)), x, "k.", "MarkerSize",8);
    end
    yline(0, "r--", "contact"); set(gca,"XTick",1:3,"XTickLabel",cfg);
    ylabel("minimum gap after onset [m]"); title("Collision avoidance")

    subplot(1,2,2); hold on; grid on
    for i = 2:3
        x = C2.post_min_TTC(C2.label == cfg(i));
        bar(i-1, mean(x), "FaceColor", ccol(i,:));
        errorbar(i-1, mean(x), std(x), "k", "LineStyle","none", "LineWidth",1.2);
        plot((i-1) + 0.22*ones(size(x)), x, "k.", "MarkerSize",8);
    end
    yline(1.5, "r--", "critical"); set(gca,"XTick",1:2,"XTickLabel",cfg(2:3)); xlim([0.4 2.6])
    ylabel("minimum TTC after takeover [s]"); title("Recovery quality")
    exportgraphics(f, fullfile(outdir,"case2_bars.png"), "Resolution",200); close(f)
end

%% 4. Hazard response (optional: runs three simulations)
if run_hazard
    Tsim = 3600; powertrain = 2; params;
    seed = 1;
    [tc, vc, tsw, lim_c] = gen_cycle(seed, Tsim, v0);
    D = struct();
    for i = 1:3
        c = ctrls(i);
        in = Simulink.SimulationInput("PACC_Tracker");
        in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
        in = in.setVariable("ADAS", double(c ~= "Human"));
        in = in.setVariable("controller", 1 + double(c == "VTG"));
        in = in.setVariable("powertrain", powertrain);
        in = in.setVariable("t_switch", tsw);
        in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
        in = in.setModelParameter("StopTime", string(Tsim));
        o = sim(in);
        D(i).t = o.simout.Time;  D(i).d = o.simout.Data;
    end
    % window around the worst hazard: lowest leader speed drop rate
    aL = D(1).d(:,5);  [~,k] = min(movmean(aL,100));
    w  = D(1).t > D(1).t(k) - 10 & D(1).t < D(1).t(k) + 25;
    f = figure("Position",[100 100 900 350]);
    subplot(1,2,1); hold on; grid on
    plot(D(1).t(w), D(1).d(w,3)*3.6, "k--", "LineWidth",1.4);
    for i = 1:3, plot(D(i).t(w), D(i).d(w,4)*3.6, "Color", col(i,:), "LineWidth",1.4); end
    xlabel("time [s]"); ylabel("speed [km/h]"); legend(["leader" ctrls], "Location","best")
    subplot(1,2,2); hold on; grid on
    for i = 1:3, plot(D(i).t(w), D(i).d(w,7), "Color", col(i,:), "LineWidth",1.4); end
    xlabel("time [s]"); ylabel("gap [m]"); legend(ctrls, "Location","best")
    exportgraphics(f, fullfile(outdir,"hazard_zoom.png"), "Resolution",200); close(f)
end

fprintf("figures written to %s\n", outdir);
end
