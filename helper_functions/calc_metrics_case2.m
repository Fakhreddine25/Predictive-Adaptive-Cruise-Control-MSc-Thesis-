function M = calc_metrics_case2(out, label, seed, powertrain, t_switch)
% Case 2 metrics: the Case 1 row, plus the takeover-specific quantities.
% simout col 8 carries the engage flag (0 = human driving, 1 = ADAS engaged).

M = calc_metrics(out, label, seed, powertrain);      % whole-run metrics
M.t_switch = t_switch;

d = out.simout.Data;  t = out.simout.Time;
vF = d(:,4);  vL = d(:,3);  gap = d(:,7);  aF = d(:,6);  eng = d(:,8) > 0.5;
a1s = movmean(aF, 100);
ttc = inf(size(vF));
cl  = vF > vL + 0.1;
ttc(cl) = gap(cl) ./ (vF(cl) - vL(cl));

% engagement instant
k = find(eng, 1);
if isempty(k)
    M.t_engage = NaN;  M.takeover_delay = NaN;      % no-ADAS reference run
else
    M.t_engage = t(k);  M.takeover_delay = t(k) - t_switch;
end

% distracted phase: from the distraction onset to the takeover (or to the end)
t_end_dist = min([M.t_engage, t(end)]);
dist = t >= t_switch & t < t_end_dist;
M.dist_dur        = t_end_dist - t_switch;
M.dist_min_TTC    = local_min(ttc(dist));
M.dist_min_gap    = local_min(gap(dist));
M.dist_min_accel  = local_min(a1s(dist));

% handover transient: the first 10 s after engagement
if isnan(M.t_engage)
    M.post_min_TTC = NaN;  M.post_min_accel = NaN;  M.post_max_gap = NaN;
else
    post = t >= M.t_engage & t < M.t_engage + 10;
    M.post_min_TTC   = local_min(ttc(post));
    M.post_min_accel = local_min(a1s(post));
    M.post_max_gap   = max(gap(post));
end

% whole phase after the distraction onset (comparable across configurations)
aft = t >= t_switch;
M.aft_min_TTC   = local_min(ttc(aft));
M.aft_min_gap   = local_min(gap(aft));
M.aft_min_accel = local_min(a1s(aft));
M.crashed_after = M.crashed && t(end) > t_switch;   % see the note in calc_metrics

% energy before and after the distraction onset, per km
eF = d(:,11);  xF = d(:,2);
i_sw = find(t >= t_switch, 1);
if isempty(i_sw)                                     % run ended before the distraction onset
    M.pre_L100km = NaN;  M.post_L100km = NaN;  return
end
km_pre  = (xF(i_sw) - xF(1))/1000;
km_post = max((xF(end) - xF(i_sw))/1000, eps);       % crash right after the onset
if powertrain == 2                                   % ICE: L/100 km
    M.pre_L100km  = (eF(i_sw) - eF(1))/745 / km_pre  * 100;
    M.post_L100km = (eF(end) - eF(i_sw))/745 / km_post * 100;
else                                                 % EV: kWh/100 km
    E_kWh = 60;
    M.pre_L100km  = (eF(1) - eF(i_sw))*E_kWh / km_pre  * 100;
    M.post_L100km = (eF(i_sw) - eF(end))*E_kWh / km_post * 100;
end
end

function y = local_min(x)
if isempty(x), y = NaN; else, y = min(x); end
end
