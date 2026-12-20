%% Vehicle parameters
VehicleParameters;
load fuel_map.mat         
%% EV energy model
ev.eta_drive   = 0.90;          % battery -> wheels
ev.eta_regen   = 0.85;          % wheels -> battery during regeneration
ev.P_aux       = 400;           % auxiliary load [W]
ev.P_regen_max = 50e3;          % motor regenerative power limit [W]
ev.v_fade      = 5/3.6;         % regen fades out below 5 km/h [m/s]
batt_capacity_kwh = 60;
E_batt_max = batt_capacity_kwh*3600*1000;
SOC_init   = 0.8;
linear_mpc;


%% Simulation parameters
Ts = 1e-3;
Ldes = 10;
Lcritical = 5;

%% Emergency braking capability
Tbf_max = 800;                     % front brake torque per wheel [N*m] -> ~0.8 g total

%% Longitudinal (acceleration-tracking) controller
lc.m       = m;
lc.A       = m*g*f0;                               % rolling resistance [N]
lc.B       = m*g*K + 0.5*ro*S*(Cx - Cz*f0);        % v^2 term
lc.C       = -0.5*ro*S*K*Cz;                       % v^4 term
lc.F_drive = max(T_compact)*i_g(3)*i_f*eta_t/Re;   % nominal max traction (3rd gear) [N]
lc.F_brake = (2*Tbf_max + 2*Tbf_max/Kb)/Re;        % max brake force [N]
lc.Kp      = 0.1;          % pedal per (m/s^2)          -- tuned in A4
lc.Ki      = 0.5;          % pedal per (m/s^2 * s)      -- tuned in A4
lc.tf      = 0.05;         % filter on measured accel [s]
lc.dt      = 0.01;         % controller sample time [s]
lc.v_hold  = 0.5;          % below this speed with a_des <= 0: hold brake [m/s]
lc.hb_hold = 0.15;          % brake pedal used to hold at standstill
load LUT_values.mat
n_vec = n_compact;
T_vec = T_compact;   % select the engine parameters
sigma_r = -0.2;
K_gain = -1200;
v0 = 11.5;             %initial speed [m/s]
omega0 = v0/Re;
Vdot0 = 0;
startingGear = 4;

n_shiftup = 2800*pi/30;
n_shiftdown = 1300*pi/30;
n_shiftup_eco = 2000*pi/30;
mu_vec = mu_dry;    % change to mu_wet to study performance on wet road
sigma_vec = sigma;
gear_vec = i_g;

%% ABS parameters
lower_acc = -80;
lower_slip = -0.17;
higher_acc = 500;
rise_rate = 50*Ts;
fall_rate = 35*Ts;
mean_acc = 50;
ABS_parameters = [-1e9;lower_slip; higher_acc; mean_acc; 1e6; fall_rate];

%% VTG parameters (Rajamani CTG law + Yanakiev-Kanellakopoulos variable headway)
vtg.L      = 4.5;        % vehicle length [m]
vtg.s0     = 3;          % standstill distance [m]
vtg.h0     = 1.5;        % nominal time gap [s]
vtg.c_h    = 0.1;        % headway sensitivity to relative speed [s^2/m]
vtg.h_min  = 1.0;        % [s]
vtg.h_max  = 2.5;        % [s]
vtg.lambda = 0.8;        % spacing-error gain [1/s], tuned in lambda_tuning.m
vtg.a_min  = -0.8*9.81;  
vtg.a_max  =  1.0;

%% Human driver model: IDM + reaction delay (Treiber et al. 2000, 2006)
hm.T      = 1.5;          % desired time gap [s]      (matched to ADAS; see note)
hm.s0     = 3;            % standstill distance [m]   (matched to ADAS; see note)
hm.a      = 1.0;          % max comfortable acceleration [m/s^2]  (= ADAS a_max)
hm.b      = 1.5;          % comfortable deceleration [m/s^2]
hm.delta  = 4;            % acceleration exponent
hm.a_min  = -0.8*9.81;    % physical braking limit (same as ADAS)
hm.a_max  = 1.0;          % same as ADAS
hm.tau_r  = 1.0;          % reaction time [s], attentive driver
hm.L      = 4.5;          % vehicle length [m]
hm.gap0   = 18.5;         % initial bumper gap [m]  (-100 vs -123 minus 4.5)

%% Case 2: distracted driver and takeover supervisor
hm_d = hm;                % distracted driver: same intent, slower reaction
hm_d.tau_r = 2.0;         % reaction time [s] (sweep 1.5 / 2.0 / 2.5)

tk.enable  = 1;           % 0 = no ADAS (distracted-driver reference run)
tk.t_dms   = 1e6;         % risk-triggered policy (never reached in a 3600 s run).
                          % Do not use inf: it becomes rtInf in the generated
                          % accelerator code and fails to compile.
tk.ttc_on  = 3.0;         % engage below this time to collision [s]
tk.thw_on  = 0.8;         % engage below this time headway [s]
tk.latency = 0.3;         % actuation latency from trigger to engagement [s]


