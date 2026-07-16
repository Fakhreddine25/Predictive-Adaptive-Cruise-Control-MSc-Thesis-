%% 2. NMPC Controller Architecture (3-State Predictive)
nx = 3;  % States: [v_ego; actual_distance; v_lead]
ny = 2;  % Outputs to track: [v_ego; actual_distance]
nlobj = nlmpc(nx, ny, 'MV', 1, 'MD', 2);

nlobj.Ts = 0.1;               
nlobj.PredictionHorizon = 40; % 4.0 seconds
nlobj.ControlHorizon = 10;    % 10 distinct pedal moves

%% 3. The Upgraded Physics Engine
% u(1) = Ego Acceleration (MV)
% u(2) = Lead Vehicle ACCELERATION (MD) <--- THE GAME CHANGER
% x(1) = v_ego, x(2) = distance, x(3) = v_lead

% State 1 (v_ego) deriv -> u(1)
% State 2 (distance) deriv -> x(3) - x(1) (Lead Vel - Ego Vel)
% State 3 (v_lead) deriv -> u(2) (Lead Accel)
nlobj.Model.StateFcn = @(x, u) [u(1); x(3) - x(1); u(2)];

% Output function still only monitors your Ego speed and Distance gap
nlobj.Model.OutputFcn = @(x, u) [x(1); x(2)];

%% 4. Hard Constraints
nlobj.MV(1).Min = -30.0; 
nlobj.MV(1).Max = 2.0;  
nlobj.OV(1).Min = 0.0; 
%% 5. The Cost Function
nlobj.Weights.OutputVariables = [0, 1000]; 
nlobj.Weights.ManipulatedVariablesRate = 0.5;

%% 6. Validation (Updated for 3 states)
% x0 = [20; 50; 20], u0 = 0, md0 = 0
validateFcns(nlobj, [20; 50; 20], 0, 0);
disp('3-State Eco-ACC NMPC successfully generated!');