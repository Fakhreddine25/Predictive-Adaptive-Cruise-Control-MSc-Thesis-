%% Full-cycle validation: VTG and MPC, 3600 s, hazards included
clear; clc
addpath(fullfile(pwd, "helper_functions"))
mpcverbosity off
Tsim = 3600; powertrain = 2; ADAS = 1;
params;

ctrls = ["VTG", "MPC"];          
T = [];
runs = struct();

for s = 1:3
    [tc, vc, tsw, lim_c] = gen_cycle(s, Tsim, v0);
    ref_acc  = [0, diff(vc)/0.1];                      % reference accel -> locate hazards
    t_hazard = tc(ref_acc < -5);                       % every sample of a -6 m/s^2 ramp
    for c = ctrls
        in = Simulink.SimulationInput("PACC_Tracker");
        in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
        in = in.setVariable("speed_limit_profile",      [tc(2:end)' lim_c(2:end)']);
        in = in.setVariable("controller", 1 + double(c == "VTG"));
        in = in.setVariable("ADAS", ADAS);
        in = in.setVariable("t_switch", tsw);
        in = in.setModelParameter("StopTime", string(Tsim));
        out = sim(in);

        d = out.simout.Data;  tt = out.simout.Time;  ok = tt > 30;
        gap = d(:,7);  vL = d(:,3);  vF = d(:,4);  aF = d(:,6);

        % time-to-collision (only while closing in)
        ttc = inf(size(gap));
        closing = vF > vL + 0.1;
        ttc(closing) = gap(closing) ./ (vF(closing) - vL(closing));

        % worst moment inside +-15 s of any hazard
        near_hz = false(size(tt));
        for th = t_hazard, near_hz = near_hz | abs(tt - th) < 15; end

        M = struct();
        M.seed = s;  M.ctrl = c;
        M.t_end        = tt(end);                               % < 3600 -> collision
        M.min_gap      = min(gap(ok));
        M.min_gap_hz   = min([gap(near_hz & ok); inf]);
        M.min_TTC      = min(ttc(ok));
        M.min_TTC_hz   = min([ttc(near_hz & ok); inf]);
        mv  = ok & vF > 1;                                      % moving only: skip standstill chatter
        a1s = movmean(aF, 100);                                 % 1 s average over the whole signal
        M.min_accel_1s = min(a1s(mv));
        M.decel_p95    = -prctile(aF(mv), 5);
        M.frac_hard    = mean(aF(mv) < -3.5);
        M.standstill   = median(gap(ok & vF < 0.05));
        M.fuel_F_g     = d(end,11) - d(1,11);
        M.fuel_L_g     = d(end,10) - d(1,10);
        M.n_hazards    = numel(unique(round(t_hazard/10)));     % hazards that fell in the cycle
        T = [T; struct2table(M)]; %#ok<AGROW>

        disp(T(end,:))

        runs.(c + "_" + s) = struct("t", tt, "d", d, "t_hazard", t_hazard);
        writetable(T, "fullcycle_validation.csv");              % saved after every run
    end
end

%% Plot the hazard with the smallest TTC (both controllers, same seed)
[~, k] = min(T.min_TTC_hz);
s = T.seed(k);
R = runs.("VTG_" + s);
Rv = runs.("VTG_" + s);
ttc_v = inf(size(Rv.t)); cl = Rv.d(:,4) > Rv.d(:,3) + 0.1;
ttc_v(cl) = Rv.d(cl,7) ./ (Rv.d(cl,4) - Rv.d(cl,3));
[~, j] = min(ttc_v);  t0 = Rv.t(j) - 5;
figure("Name", "Worst hazard, seed " + s)
for c = ctrls
    R = runs.(c + "_" + s);  w = R.t > t0 - 10 & R.t < t0 + 25;
    subplot(3,1,1); hold on; plot(R.t(w), R.d(w,4), "DisplayName", c + " follower"); ylabel("speed [m/s]")
    subplot(3,1,2); hold on; plot(R.t(w), R.d(w,7), "DisplayName", c);             ylabel("gap [m]")
    a_plot = movmean([0; diff(R.d(:,4))]/0.01, 50);          % follower accel from speed
    subplot(3,1,3); hold on; plot(R.t(w), a_plot(w), "DisplayName", c); ylabel("accel [m/s^2]")
end
subplot(3,1,1); plot(R.t(w), R.d(w,3), "k--", "DisplayName", "leader"); legend; grid on
subplot(3,1,2); legend; grid on
subplot(3,1,3); legend; grid on; xlabel("time [s]")