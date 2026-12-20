
clear; clc
addpath(fullfile(pwd, "helper_functions"))
params;

mdl = "accel_step_test";  load_system(mdl)
WD  = mdl + "/Vehicle Dynamics/Vehicle Model/Wheel dynamics/";
ev  = [5 0.5 10; 10 -2 13; 13 0 18; 18 -6 25];          % [t_step, target, t_next]

for k_val = ["0.1", "1"]
    for w = ["FL", "FR", "RL", "RR"]
        set_param(WD + w + " wheel/Constant1", "Value", k_val);   % in memory only
    end
    out = sim(mdl);
    acc = out.simout.Data(:,1);  spd = out.simout.Data(:,2);  t = out.simout.Time;

    fprintf("\n=== Constant1 = %s ===\n", k_val);
    for k = 1:size(ev,1)
        t0 = ev(k,1); tgt = ev(k,2); t1 = ev(k,3);
        a0 = mean(acc(t > t0-0.5 & t < t0));
        w_ = t >= t0 & t < t1 & spd > 1;
        i63 = find(w_ & (acc - a0)/(tgt - a0) >= 0.63, 1);
        fprintf("step %+5.1f -> %+4.1f: tau63 = %.2f s, settled = %+.2f\n", ...
                a0, tgt, t(i63) - t0, mean(acc(w_ & t > t0 + 1)));
    end
    slow  = t > 18 & spd < 1;                         % crawling / stopped
    fast  = t > 5 & t < 18 & spd > 3;                 % normal driving, for comparison
    sgn   = @(x) sum(diff(sign(x(abs(x) > 0.05))) ~= 0);
    fprintf("near standstill : max |a| = %5.2f m/s^2, sign changes = %d\n", max(abs(acc(slow))), sgn(acc(slow)));
    fprintf("while driving   : max |a| = %5.2f m/s^2, sign changes = %d\n", max(abs(acc(fast))), sgn(acc(fast)));
    fprintf("stop time from -6 step: %.2f s\n", t(find(t > 18 & spd < 0.05, 1)) - 18);
end
close_system(mdl, 0);  