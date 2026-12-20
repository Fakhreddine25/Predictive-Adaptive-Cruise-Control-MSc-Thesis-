%% Build the engine fuel-flow map from the MathWorks GT-POWER dataset (2.0 L NA SI I4)

VehicleParameters;                                   % for T_compact
raw = readtable(which("Engine_Data_SI_NA_2L_I4.xls"), VariableNamingRule="preserve");

ok  = raw.BSFC > 0 & raw.FUELFLOW > 0;
raw = raw(ok,:);
G   = findgroups(raw.SPEED, raw.LOAD_CMD);
nG  = max(G);
rpm_pts = zeros(nG,1); btq_pts = zeros(nG,1); ff_pts = zeros(nG,1);
for g = 1:nG
    r = raw(G == g, :);
    [~, k] = min(r.BSFC);
    rpm_pts(g) = r.SPEED(k);  btq_pts(g) = r.BTQ(k);  ff_pts(g) = r.FUELFLOW(k);   % kg/s
end

% grid in the 2.0 L engine's own torque (scaled to the vehicle in fuel_rate)
fm.rpm = 800:200:5600;                               % engine speed breakpoints [rpm]
fm.Tq  = 0:10:180;                                   % 2.0 L brake-torque breakpoints [N*m]
F = scatteredInterpolant(rpm_pts, btq_pts, ff_pts, "natural", "nearest");
[RR, TT] = meshgrid(fm.rpm, fm.Tq);
fm.tbl = max(F(RR, TT), 0);                          % fuel flow [kg/s], rows = torque, cols = rpm

% scaling to the vehicle engine and operating logic
fm.kT     = max(btq_pts) / max(T_compact);           % torque (displacement) ratio 2.0 L -> vehicle
fm.idle   = 0.6 * 0.745 / 3600 * 1000;               % idle: 0.6 L/h gasoline -> g/s
fm.Te_off = 0.5;                                     % below this torque: no power demand [N*m]
fm.v_cut  = 1.0;                                     % above this speed with no demand: fuel cut [m/s]
save(fullfile(fileparts(mfilename("fullpath")), "fuel_map.mat"), "fm");

% sanity check: BSFC of the scaled map at typical operating points
fprintf("kT = %.3f\n", fm.kT);
for rpm = [1500 2000 3000]
    for Te = [20 50 80]
        mdot = interp2(fm.rpm, fm.Tq, fm.tbl, rpm, min(Te*fm.kT, fm.Tq(end))) * 1000 / fm.kT;
        P = Te * rpm*pi/30 / 1000;
        fprintf("rpm %4d  Te %3d Nm  fuel %.3f g/s  BSFC %4.0f g/kWh\n", rpm, Te, mdot, mdot*3600/P);
    end
end