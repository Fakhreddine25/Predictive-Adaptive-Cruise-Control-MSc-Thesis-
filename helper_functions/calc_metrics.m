function M = calc_metrics(out, label, seed, powertrain)

d = out.simout.Data;
t = out.simout.Time;

M.label   = string(label);
M.seed    = seed;
M.t_end   = t(end);
early = false;
try
    early = ~strcmpi(out.SimulationMetadata.ExecutionInfo.StopEvent, "ReachedStopTime");
catch
    try                                              
        st = out.SimulationMetadata.ModelInfo.StopTime;
        if ischar(st) || isstring(st), st = str2double(st); else, st = double(st); end
        early = t(end) < st - 1;
    catch
    end
end
M.crashed = min(d(:,7)) <= 0 || early;

M.dist_L_km = (d(end,1) - d(1,1))/1000;
M.dist_F_km = (d(end,2) - d(1,2))/1000;

ok = t > 30;                                   % skip start-up transient
gap = d(ok,7);  vF = d(ok,4);  tt = t(ok);
[M.min_gap, k]  = min(gap);
M.t_min_gap     = tt(k);
M.vF_at_min_gap = vF(k);

moving = vF > 2;
M.median_gap     = median(gap(moving));
M.median_timegap = median(gap(moving) ./ vF(moving));

% Energy: final values (fuel in g for ICE, SoC fraction for EV)
M.energy_L_start = d(1,10);   M.energy_L_end = d(end,10);
M.energy_F_start = d(1,11);   M.energy_F_end = d(end,11);

vF_all = d(:,4);  aF = d(:,6);
mv  = ok & vF_all > 1;                       % moving only
a1s = movmean(aF, 100);
M.min_accel_1s = min(a1s(mv));
M.decel_p95    = -prctile(aF(mv), 5);
M.frac_hard    = mean(aF(mv) < -3.5);
vL_all = d(:,3);
ttc = inf(size(vF_all));
cl  = vF_all > vL_all + 0.1;
ttc(cl) = d(cl,7) ./ (vF_all(cl) - vL_all(cl));
M.min_TTC        = min(ttc(ok));
M.frac_THW_lt1   = mean(d(mv,7) ./ vF_all(mv) < 1);            
M.standstill_gap = median(d(ok & vF_all < 0.05, 7));

% Driving aggressiveness (after warm-up)
M.accel_rms = rms(aF(mv));                         % m/s^2, moving only
vk  = vF_all(ok);   xk = d(ok,2);
dv2 = diff(vk.^2);
M.PKE = sum(dv2(dv2 > 0)) / (xk(end) - xk(1));     % positive kinetic energy, m/s^2
vk  = d(ok,3);      xk = d(ok,1);
dv2 = diff(vk.^2);
M.PKE_L = sum(dv2(dv2 > 0)) / (xk(end) - xk(1));   % same for the leader

if powertrain == 2                                   % ICE: grams of fuel
    M.fuel_F_g = d(end,11) - d(1,11);   M.fuel_L_g = d(end,10) - d(1,10);
    M.fuel_F_L100km = M.fuel_F_g/745 / M.dist_F_km * 100;
    M.fuel_L_L100km = M.fuel_L_g/745 / M.dist_L_km * 100;
    M.energy_delta_pct = 100*(M.fuel_F_L100km/M.fuel_L_L100km - 1);
else                                                 % EV: SoC fraction
    E_kWh = 60;                                      % keep equal to batt_capacity_kwh
    M.E_F_kWh100km = (d(1,11) - d(end,11))*E_kWh / M.dist_F_km * 100;
    M.E_L_kWh100km = (d(1,10) - d(end,10))*E_kWh / M.dist_L_km * 100;
    M.energy_delta_pct = 100*(M.E_F_kWh100km/M.E_L_kWh100km - 1);
end
end