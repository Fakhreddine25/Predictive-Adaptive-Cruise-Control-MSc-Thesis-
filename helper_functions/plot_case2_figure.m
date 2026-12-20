% Draws the Case 2 timeline figure from D and tsw already in the workspace
% (produced by make_case2_figure). Acceleration is derived from the logged
% speed, so the figure does not depend on the accelerometer channel.
outdir = "C:\Users\karee\Desktop\Thesis\Figures\results";
if ~exist(outdir, "dir"), mkdir(outdir); end

te = D(2).t(find(D(2).d(:,8) > 0.5, 1));        % engagement instant
lbl = ["no assistance","VTG takeover"];
col = [0.85 0.33 0.10; 0.00 0.45 0.74];
t0  = tsw - 10;  t1 = D(2).t(end);

f = figure("Position",[100 100 900 750]);
tl = tiledlayout(3,1);

nexttile; hold on; grid on
plot(D(2).t, D(2).d(:,3)*3.6, "k--", "LineWidth",1.2);
plot(D(2).t, D(2).d(:,4)*3.6, "Color", col(2,:), "LineWidth",2.4);   % thick, below
plot(D(1).t, D(1).d(:,4)*3.6, "Color", col(1,:), "LineWidth",1.1);   % thin, on top
xline(tsw,"m","LineWidth",1.2); xline(te,"r","LineWidth",1.2);
xlim([t0 t1]); ylabel("speed [km/h]");
legend(["leader" lbl(2) lbl(1)], "Location","northwest")

nexttile; hold on; grid on
plot(D(2).t, D(2).d(:,7), "Color", col(2,:), "LineWidth",2.4);
plot(D(1).t, D(1).d(:,7), "Color", col(1,:), "LineWidth",1.1);
plot(D(1).t(end), D(1).d(end,7), "rx", "MarkerSize",14, "LineWidth",2.5);
yline(0,"k:"); xline(tsw,"m","LineWidth",1.2); xline(te,"r","LineWidth",1.2);
xlim([t0 t1]); ylabel("gap [m]");

nexttile; hold on; grid on
for k = [2 1]
    a = movmean(gradient(D(k).d(:,4), D(k).t), 100);      % from the logged speed
    plot(D(k).t, a, "Color", col(k,:), "LineWidth", 2.4 - 1.3*(k==1));
end
xline(tsw,"m","LineWidth",1.2); xline(te,"r","LineWidth",1.2);
xlim([t0 t1]); ylabel("accel, 1 s mean [m/s^2]"); xlabel("time [s]");
title(tl, "Case 2: distraction onset (magenta), takeover (red), collision (x)");
exportgraphics(f, fullfile(outdir,"case2_timeline.png"), "Resolution",200); close(f)
fprintf("case2_timeline.png written (onset %.1f s, takeover %.1f s, collision %.1f s)\n", ...
    tsw, te, D(1).t(end));
