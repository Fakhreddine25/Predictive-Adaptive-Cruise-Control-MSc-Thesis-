%% Clean Data

x_e = squeeze(double(x_ego));
x_l = squeeze(double(x_lead));
time_vec = squeeze(double(tout));
num_data_points = length(time_vec); 

%% Setup figure

figure('Name','ACC Dynamic Simulation','Color','w','Position',[500,500,1000,400]);
hold on
grid on

road_width = 12;
ylim([-road_width,road_width]);
yticks([-road_width/2, 0, road_width/2]);
yticklabels({'Right Lane', 'Center Lane', 'Left Lane'});
xlabel('Longitudinal Distance [m]');
title('Follower (blue) vs Leader (red)');

%% Car Dimensions

car_len = 4.5;
car_wid = 2.0;

%% Initialize cars

ego_rect = rectangle('Position', [x_e(1)-car_len, -car_wid/2, car_len, car_wid], ...
    'FaceColor',[0 0.447 0.741],'EdgeColor','k','LineWidth',1.5);
lead_rect = rectangle('Position', [x_l(1)-car_len, -car_wid/2, car_len, car_wid], ...
    'FaceColor',[0.85 0.325 0.098],'EdgeColor','k','LineWidth',1.5);

% Initialize Dynamic Text
dis_text = text(0,0,'','FontSize',12,'FontWeight','bold');
time_text = text(0,0,'','FontSize',12);
acc_warning = text(0,0,'','FontSize',14,'FontWeight','bold','Color','r');

%% Downsampling for a smooth animation

target_frames = 2400;
stride = max(1, floor(num_data_points / target_frames));

for i = 1:stride:num_data_points

    curr_ego_x = x_e(i);
    curr_lead_x = x_l(i);
    current_distance = curr_lead_x - curr_ego_x - car_len;

    % Update Car Graphics
    set(ego_rect, 'Position', [curr_ego_x - car_len, -car_wid/2, car_len, car_wid]);
    set(lead_rect, 'Position', [curr_lead_x - car_len, -car_wid/2, car_len, car_wid]);

    % Update Camera Dynamic View
    view_min = min(curr_ego_x, curr_lead_x) -20;
    view_max = max(curr_ego_x, curr_lead_x) + 40;

    if (view_max - view_min) < 80
        center_pt = (view_max + view_min) / 2;
        view_min = center_pt - 40;
        view_max = center_pt + 40;
    end
    xlim([view_min, view_max]);

    % Update Text Information
    set(dis_text, 'Position', [view_min + 5, road_width - 3]);
    set(dis_text, 'String', sprintf('Distance: %.2f m', current_distance));

    set(time_text, 'Position', [view_min + 5, road_width - 5]);
    set(time_text, 'String', sprintf('Time: %.2f s', time_vec(i)));

    % Trigger ACC Warning Text
    set(acc_warning, 'Position', [view_min + 5, -road_width + 3]);
    if current_distance < 10
        set(acc_warning, 'String', 'EMERGENCY: ACC ENGAGED');
    else
        set(acc_warning, 'String','');
    end

    drawnow limitrate;

    pause(0.16) % for smoother animation

end

drawnow;
disp('Animation Complete!')
