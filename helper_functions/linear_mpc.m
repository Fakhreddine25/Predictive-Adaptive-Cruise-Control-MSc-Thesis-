%% Linear MPC for ACC  (states: v_ego, gap, v_lead, a_ego)
mpcverbosity off;
tau_mpc = 0.1;      % actuator lag assumed in the internal model [s] (measure in Phase 2.3)
mpc_h       = 1.5;      % time gap of the spacing policy [s]
mpc_s0      = 3;        % standstill distance [m]
Ts_mpc  = 0.1;      % MPC sample time [s]

A_mpc  = [0 0 0 1;
     -1 0 1 0;
      0 0 0 0;
      0 0 0 -1/tau_mpc];
Bu_mpc = [0; 0; 0; 1/tau_mpc];      % manipulated variable: commanded acceleration
Bv_mpc = [0; 0; 1; 0];              % measured disturbance: lead acceleration

C_mpc  = [ 1 0 0 0;                 % y1 = v_ego
      -mpc_h 1 0 0];                % y2 = gap - h*v_ego     (ref = s0)

sys = setmpcsignals(ss(A_mpc, [Bu_mpc Bv_mpc], C_mpc, zeros(2,2)), 'MV', 1, 'MD', 2);

mpcobj = mpc(sys, Ts_mpc, 40, 6);          % P = 40 (4 s), M = 6

mpcobj.MV.Min     = -0.8*9.81;          
mpcobj.MV.Max     =  1.0;
mpcobj.MV.RateMin = -1.0;                  % per step -> -10 m/s^3 jerk
mpcobj.MV.RateMax =  0.5;

mpcobj.OV(2).Min     = 2;                  % gap >= 2 + mpc_h*v_ego
mpcobj.OV(2).MinECR  = 0.1;
mpcobj.OV(1).Max    = 30;      % placeholder; overridden at run time by the ymax inport
mpcobj.OV(1).MaxECR = 0.1;     % near-hard

mpcobj.Weights.OutputVariables         = [0.2 1];   % [speed, spacing]
mpcobj.Weights.ManipulatedVariables    = 0.1;
mpcobj.Weights.ManipulatedVariablesRate = 1;
disp('Linear ACC MPC Controller Successfully Created!');