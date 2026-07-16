
%% 1. Route segments (speed zones)
% Format: [min speed, max speed, duration, number of traffic lights]

routes = [
    40, 60, 180, 3;  % Zone 1 (Yellow - PoliTO Start): 40-60 kmph, ~3 lights
    20, 30, 400, 8;  % Zone 2 (Red - Porta Nuova): 20-30 kmph, ~8 lights
    30, 40, 320, 3;  % Zone 3 (Yellow - Via Accademia Albertina): 30-40 kmph, ~3 lights
    20, 30, 600, 12; % Zone 4 (Red - Centro Via Po): 20-30 kmph, ~ heavy taffic lights
    40, 60, 720, 14; % Zone 5 (Yellow - Centro - Linea 13 - Corso Inghliterra): 40-60 kmph, ~ heavy taffic lights
    40, 50, 320, 7;  % Zone 6 (Yellow - Corso Peschiera): 40-50 kmph, ~7 lights
    50, 70, 180, 2;  % Zone 7 (Blue - Corso Racconigi): 50-70 kmph, ~2 lights
    40, 60, 240, 7;  % Zone 8 (Yellow - Corso Enrico De Nicola): 40-60 kmph, ~7 lights
    50, 70, 60, 2;   % Zone 9 (Blue - Corso Dante): 50-70 kmph, ~2 lights
    40, 50, 320, 4;  % Zone 10 (Yellow - Via Madam Cristina): 40-50 kmph, ~4 lights
    50, 70, 60, 2;   % Zone 11 (Blue - Corso Sommeiller): 50-70 kmph, ~2 lights
    40, 50, 180, 4;  % Zone 12 (Yellow - Corso Luigi Einaudi): 40-50 kmph, ~4 lights
    40, 60, 90, 2;   % Zone 13 (Yellow - Corso Duca Degli Abruzzi): 40-60 kmph, ~2 lights
    ];

dt = 0.1; % Sample time in seconds
red_light_duration = 20; % 20 seconds wait
num_hazards = 3; % Number of random hazardous events per run
hazard_acc_mps2 = -6.0; % Hard braking of a deceleration 6.0 m/s^2
hazard_stop_duration = 5; % 5 seconds effects of stopping/slowing after the hazard

%% 2. Velocity profile with realistic randomness

v_target_mps = [];
p = 0.2; % Probability of a red a light
rand_interval = 10; % Change speed target every 10 seconds to induce realistic randomness

for i = 1: size(routes, 1)
    min_speed_mps = routes(i,1) / 3.6; 
    max_speed_mps = routes(i,2) / 3.6;
    duration = routes(i,3);
    num_lights = routes(i,4) * p;

    % Create a time vector with time sampling dt spacing and create random
    % points along each segment
    t_segment = 0:dt:(duration-dt);
    t_rand_points = 0:rand_interval:duration;

    if t_rand_points(end) < duration
        t_rand_points = [t_rand_points, duration];
    end

    % Generate random velocityies within speed limits at the random time
    % points of each segment
    rand_speeds_mps = min_speed_mps + (max_speed_mps - min_speed_mps) * rand(1, length(t_rand_points));

    % Interpolate between discontinuity 
    segment_v = interp1(t_rand_points, rand_speeds_mps, t_segment, "pchip");

    % Inject red lights across the segments
    if num_lights > 0
        light_spacing = floor(length(segment_v) / (num_lights+1));
        for j = 1:floor(num_lights) %Safely handle fractional light probability
            stop_idx = j * light_spacing;
            end_idx = min(stop_idx + floor(red_light_duration/dt), length(segment_v ...
                ));
            segment_v(stop_idx : end_idx) = 0;
        end
    end

    v_target_mps = [v_target_mps, segment_v];
end

% Ensure the trip ends at 0 m/s at PoliTO
v_target_mps = [v_target_mps, zeros(1, 100/dt)];
time_vector = (0:length(v_target_mps)-1) * dt;

%% 3. Kinematic Constraints
v_actual_mps = zeros(size(v_target_mps));
v_actual_mps(1) = 0;
max_acc = 2.0 * dt;
min_acc = -2.5 * dt;

for k = 2:length(v_actual_mps)
    dv = v_target_mps(k) - v_target_mps(k-1);

    if dv > max_acc
        dv = max_acc;
    elseif dv < min_acc
        dv = min_acc;
    end

    v_actual_mps(k) = v_target_mps(k-1) + dv;
end

%% 4. Low-Pass Filter for smoothness
window_size = 50; % 5-second smoothing window
b_prof = (1/window_size)*ones(1, window_size);
a_prof = 1;
v_smoothed_mps = filter(b_prof, a_prof, v_actual_mps);

v_smoothed_mps = [v_smoothed_mps(window_size/2:end), zeros(1, window_size/2 - 1)];
v_smoothed_mps(1) = 0; 

valid_hazard_range = (window_size * 2) : (length(v_smoothed_mps) - 200);
hazard_indices = valid_hazard_range(randperm(length(valid_hazard_range), num_hazards));
hazard_indices = sort(hazard_indices);

hazard_acc_step = hazard_acc_mps2 * dt;
stop_samples = hazard_stop_duration / dt;

for i = 1:num_hazards
    idx = hazard_indices(i);

    if v_smoothed_mps(idx) > (10/3.6)
        current_v = v_smoothed_mps(idx);

        brake_duration_samples = ceil(abs(current_v / hazard_acc_step));
        for j = 1:brake_duration_samples
            if (idx * j) < length(v_smoothed_mps)

                current_v = max(0, current_v + hazard_acc_step);
                v_smoothed_mps(idx + j) = current_v;
            end
        end

        stop_start_idx = idx + brake_duration_samples;
        stop_end_idx = min(stop_start_idx + stop_samples, length(v_smoothed_mps));
        v_smoothed_mps(stop_start_idx : stop_end_idx) = 0;

        recovery_idx = stop_end_idx;
        while recovery_idx < (length(v_smoothed_mps) -1)
            target_v = v_smoothed_mps(recovery_idx + 1);
            current_v = v_smoothed_mps(recovery_idx);

            dv = target_v - current_v;

            if dv <= max_acc && dv >= min_acc
                break;
            end

            v_smoothed_mps(recovery_idx + 1) = current_v + max_acc;
            recovery_idx = recovery_idx + 1;
        end
    end
end

%% 5. Fromat for Simulink and Save to .mat
DriveCycleData = [time_vector', v_smoothed_mps'];
save('torino_drive_cycle.mat', "DriveCycleData");
% disp("Successfully generated and saved 'torino_drive_cycle.mat'!");

%% 6. Plot
figure
plot(time_vector, v_smoothed_mps, 'LineWidth',1.5,'Color','#0072BD');
title('Longitudinal Velocity Profile: PoliTO Loop');
xlabel('Time [s]');
ylabel('Velocity [m/s]');
grid on;
hold on;
yline(30/3.6, '--r', '30 kmph Centro Limit');
yline(70/3.6, '--g', '70 kmph Max Limit');