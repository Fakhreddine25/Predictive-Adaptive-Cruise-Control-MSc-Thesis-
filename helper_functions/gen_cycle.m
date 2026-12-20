function [time_vector, v_mps, t_switch, v_limit, t_hazards] = gen_cycle(seed, Tsim, v0)
% Synthetic Torino urban drive cycle (reproducible).

rng(seed);

%% 1. Route segments: [min km/h, max km/h, duration s, max number of lights]
routes = [
    40, 60, 180, 3;   % Zone 1  (PoliTO start)
    20, 30, 400, 8;   % Zone 2  (Porta Nuova)
    30, 40, 320, 3;   % Zone 3  (Via Accademia Albertina)
    20, 30, 600, 12;  % Zone 4  (Centro, Via Po)
    40, 60, 720, 14;  % Zone 5  (Corso Inghilterra)
    40, 50, 320, 7;   % Zone 6  (Corso Peschiera)
    50, 70, 180, 2;   % Zone 7  (Corso Racconigi)
    40, 60, 240, 7;   % Zone 8  (Corso Enrico De Nicola)
    50, 70, 60, 2;    % Zone 9  (Corso Dante)
    40, 50, 320, 4;   % Zone 10 (Via Madama Cristina)
    50, 70, 60, 2;    % Zone 11 (Corso Sommeiller)
    40, 50, 180, 4;   % Zone 12 (Corso Luigi Einaudi)
    40, 60, 90, 2;    % Zone 13 (Corso Duca degli Abruzzi)
    ];

dt = 0.1;                   % sample time [s]
red_light_duration = 20;    % [s]
p = 0.2;                    % probability that each light is red
rand_interval = 10;         % new random speed target every 10 s
num_hazards = 3;
hazard_acc = -6.0;          % hazard deceleration [m/s^2]
hazard_stop = 5;            % standstill after hazard [s]
max_acc = 2.0 * dt;         % max speed increase per sample
min_acc = -2.5 * dt;        % max speed decrease per sample

%% 2. Random speed per zone + red lights
v_target = [];
lim=[];
for i = 1:size(routes,1)
    vmin = routes(i,1)/3.6; vmax = routes(i,2)/3.6; dur = routes(i,3);
    t_seg = 0:dt:dur-dt;
    t_pts = unique([0:rand_interval:dur, dur]);
    seg = interp1(t_pts, vmin + (vmax-vmin)*rand(size(t_pts)), t_seg, "pchip");

    n_lights = routes(i,4);
    n_red = sum(rand(1, n_lights) < p);            % each light red with probability p
    if n_red > 0
        spacing = floor(numel(seg)/(n_lights+1));
        lights = sort(randperm(n_lights, n_red));  % which of the lights are red
        for j = lights
            k = j*spacing;
            seg(k:min(k + red_light_duration/dt, numel(seg))) = 0;
        end
    end
    v_target = [v_target, seg]; %#ok<AGROW>
    lim = [lim, routes(i,2)/3.6 * ones(size(seg))];   %#ok<AGROW>
end
v_target = [v_target, zeros(1, round(100/dt))];    % final stop
lim = [lim, lim(end)*ones(1, round(100/dt))];

%% Speed-limit anticipation: reach a lower limit by the time the zone starts
a_lim = 1.5;                                   % comfortable deceleration toward a new, lower limit [m/s^2]
for k = numel(lim)-1:-1:1
    lim(k) = min(lim(k), lim(k+1) + a_lim*dt); % backward pass: start slowing before the boundary
end

%% 3. Acceleration limits
v = zeros(size(v_target));
v(1) = v0;
for k = 2:numel(v)
    dv = min(max(v_target(k) - v(k-1), min_acc), max_acc);  % limit vs. previous LIMITED value
    v(k) = max(v(k-1) + dv, 0);
end

%% 4. Smoothing (centred 5 s moving average, same length)
v = movmean(v, 50);

%% 5. Hazards (only inside the simulated window)
last_idx = min(numel(v), round(Tsim/dt)) - round(30/dt);   % leave 30 s margin before Tsim
hz = sort(randperm(last_idx - 100, num_hazards) + 100);
t_hazards = [];                                   % onset time of the hazards actually applied
for idx = hz
    if v(idx) <= 10/3.6, continue; end            % skip: vehicle already nearly stopped
    t_hazards(end+1) = (idx-1)*dt; %#ok<AGROW>
    cur = v(idx);
    n = ceil(cur / abs(hazard_acc*dt));
    for j = 1:n                                   % braking ramp
        if idx + j > numel(v), break; end
        cur = max(0, cur + hazard_acc*dt);
        v(idx + j) = cur;
    end
    s = min(idx + n, numel(v));
    e = min(s + round(hazard_stop/dt), numel(v));
    v(s:e) = 0;                                   % standstill
    r = e;                                        % recovery ramp back to the cycle
    while r < numel(v) && v(r+1) - v(r) > max_acc
        v(r+1) = v(r) + max_acc;
        r = r + 1;
    end
end

%% 6. Outputs
time_vector = (0:numel(v)-1)*dt;
v_mps = v;
v_limit = lim;


lead_in = 30 + 60*rand;                           % attentive-to-distracted lead time [s]
cand = t_hazards(t_hazards > Tsim/2 + lead_in);
if isempty(cand), cand = t_hazards(t_hazards > lead_in); end
if isempty(cand)
    t_switch = Tsim/2 + rand*Tsim/2;              % fallback: no usable hazard
else
    t_switch = cand(end) - lead_in;
end
end