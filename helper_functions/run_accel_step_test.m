clear; clc
addpath(fullfile(pwd,"helper_functions"))
params;
out = sim("accel_step_test");
acc = out.simout.Data(:,1); spd = out.simout.Data(:,2); t = out.simout.Time;
ev = [5 0.5 10; 10 -2 13; 13 0 18; 18 -6 25];                 % [t_step, target, t_next]
for k = 1:size(ev,1)
    t0 = ev(k,1); tgt = ev(k,2); t1 = ev(k,3);
    a0 = mean(acc(t > t0-0.5 & t < t0));
    w  = t >= t0 & t < t1 & spd > 1;                          % ignore the stop itself
    r  = (acc - a0)/(tgt - a0);
    i63 = find(w & r >= 0.63, 1);
    fprintf("step %+5.1f -> %+4.1f: tau63 = %.2f s, settled = %+.2f\n", ...
        a0, tgt, t(i63) - t0, mean(acc(w & t > t0 + 1)));
end