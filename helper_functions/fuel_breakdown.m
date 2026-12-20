
clear; clc
Tsim = 3600;
powertrain = 2;
params;

seed  = 5;                          
ctrls = ["Human", "VTG"];

[tc, vc, tsw, lim_c] = gen_cycle(seed, Tsim, v0);
FB = table();
for c = ctrls
    in = Simulink.SimulationInput("PACC_Tracker");
    in = in.setVariable("velocity_profile_leading", [tc(2:end)' vc(2:end)']);
    in = in.setVariable("ADAS", double(c ~= "Human"));
    in = in.setVariable("controller", 1 + double(c == "VTG"));
    in = in.setVariable("powertrain", powertrain);
    in = in.setVariable("t_switch", tsw);
    in = in.setVariable("speed_limit_profile", [tc(2:end)' lim_c(2:end)']);
    in = in.setModelParameter("StopTime", string(Tsim));
    out = sim(in);
    FB = [FB; fuel_phases(out, c, lc)]; 
end
disp(FB)
writetable(FB, "fuel_breakdown_seed" + seed + ".csv");

function T = fuel_phases(out, c, lc)
LHV = 43e3;                                           % J/g, gasoline
d = out.simout.Data;  t = out.simout.Time;
ok = t > 30;
t = t(ok);  vF = d(ok,4);  aF = d(ok,6);  mf = d(ok,11);
dt   = [diff(t); 0];
mdot = [diff(mf) ./ diff(t); 0];                      % g/s

Fx = lc.m*aF + lc.A + lc.B*vF.^2 + lc.C*vF.^4;
Pw = max(Fx .* vF, 0);                                % W

stop   = vF < 0.05;
cut    = ~stop & mdot < 1e-4;                         % fuel cut (coasting/braking)
accel  = ~stop & ~cut & aF >  0.1;
decel  = ~stop & ~cut & aF < -0.1;
cruise = ~stop & ~cut & ~accel & ~decel;

rpm = nan(size(t));
try
    L = out.logsout;  we = [];
    for i = 1:L.numElements                      
        e = L.getElement(i);
        if e.Name == "we_F" || endsWith(e.BlockPath.getBlock(1), "/Fuel/we_F")
            we = e.Values;  break
        end
    end
    if we.Time(1) > t(1) + 1 || we.Time(end) < t(end) - 1
        fprintf(2, "  we_F covers only %.0f-%.0f s: uncheck 'Limit data points' in its logging properties\n", ...
            we.Time(1), we.Time(end));
    end
    rpm = interp1(we.Time, squeeze(we.Data), t) * 30/pi;
catch
    fprintf("  (we_F not logged - rpm column is NaN)\n");
end

ph    = {stop, cut, accel, cruise, decel};
names = ["stopped","fuel_cut","accel","cruise","decel_fueled"];
T = table();
for k = 1:numel(ph)
    msk = ph{k};
    T = [T; table(c, names(k), sum(dt(msk)), sum(mdot(msk).*dt(msk)), ...
         sum(Pw(msk).*dt(msk))/3.6e6, median(rpm(msk)), median(vF(msk))*3.6, ...
         'VariableNames', ["ctrl","phase","time_s","fuel_g","wheel_kWh","rpm_med","kmh_med"])]; 
end

fuel = sum(mdot.*dt);  Ew = sum(Pw.*dt);
fprintf("%-5s  fuel %.0f g   wheel work %.2f kWh   fuel/wheel %.0f g/kWh   tank-to-wheel eff %.1f %%\n", ...
    c, fuel, Ew/3.6e6, fuel/(Ew/3.6e6), 100*Ew/(fuel*LHV));
end
