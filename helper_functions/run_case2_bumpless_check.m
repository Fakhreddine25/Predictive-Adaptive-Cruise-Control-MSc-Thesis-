
clear; clc
Tsim = 3600; powertrain = 2; params;
seed = 2;        % distraction starts at ~51 km/h: the handover must happen in
                 % steady driving, not in a standstill launch (seed 1 starts at 2.7 km/h)

[tc, vc, tsw, lim_c, hz] = gen_cycle(seed, Tsim, v0);
t_stop = tsw + 60;                                   % well before the hazard
fprintf("seed %d: distraction at %.1f s, hazard at %.0f s, run stops at %.1f s\n", ...
    seed, tsw, min(hz(hz>tsw)), t_stop);

tk_run = tk;  tk_run.enable = 1;  tk_run.t_dms = 1.0; % attention-triggered
in = Simulink.SimulationInput("PACC_Tracker_override");
in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
in = in.setVariable("controller", 1);                 % 1 = MPC
in = in.setVariable("powertrain", powertrain);
in = in.setVariable("t_switch", tsw);
in = in.setVariable("tk", tk_run);
in = in.setModelParameter("StopTime", string(t_stop));
out = sim(in);

d = out.simout.Data;  t = out.simout.Time;
eng = d(:,8) > 0.5;
k = find(eng, 1);
if isempty(k)
    fprintf(2, "the supervisor never engaged - check tk.t_dms and the engage wiring\n");
    return
end
te = t(k);
fprintf("engaged at %.2f s (%.2f s after the distraction onset)\n", te, te - tsw);

aF = d(:,6);
i0 = find(t >= te - 0.2, 1);  i1 = find(t >= te + 0.2, 1);
step  = abs(aF(i1) - aF(i0));
jerk  = max(abs(diff(aF(t > te & t < te + 1)))) / (t(2)-t(1));
fprintf("acceleration before %.3f  after %.3f  step %.3f m/s^2\n", aF(i0), aF(i1), step);
fprintf("peak jerk in the first second after engagement: %.1f m/s^3\n", jerk);
fprintf("speed %.1f km/h, gap %.1f m at engagement\n", d(k,4)*3.6, d(k,7));
if d(k,4) < 2
    fprintf(2, "INCONCLUSIVE: the handover happened at standstill (clutch launch transient).\n");
    fprintf(2, "Pick a seed whose distraction starts while cruising.\n");
elseif step < 0.5
    fprintf("PASS: bumpless handover.\n");
else
    fprintf(2, "FAIL: the MPC starts from a stale state - check its mv (ext.mv) input.\n");
end

w = t > te - 10 & t < te + 20;
figure; tl = tiledlayout(3,1);
nexttile; plot(t(w), d(w,3)*3.6, "k--", t(w), d(w,4)*3.6, "b"); grid on
xline(te,"r"); ylabel("speed [km/h]"); legend("leader","follower")
nexttile; plot(t(w), d(w,7), "b"); grid on; xline(te,"r"); ylabel("gap [m]")
nexttile; plot(t(w), aF(w), "b"); grid on; xline(te,"r")
ylabel("accel [m/s^2]"); xlabel("time [s]")
title(tl, "MPC handover triggered by driver monitoring (red = engage)");
