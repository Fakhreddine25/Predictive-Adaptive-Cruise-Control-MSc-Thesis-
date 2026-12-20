function S = summarize_batch(csvfile)
T = readtable(csvfile, "TextType","string");
vars = ["min_TTC","min_accel_1s","frac_hard","min_gap","standstill_gap", ...
        "median_timegap","accel_rms","PKE","PKE_L", ...
        "crashed","takeover_delay","dist_dur","dist_min_TTC","dist_min_gap", ...
        "post_min_TTC","post_min_accel","post_max_gap", ...
        "aft_min_TTC","aft_min_gap","aft_min_accel", ...
        "fuel_F_L100km","E_F_kWh100km","energy_delta_pct"];
vars = vars(ismember(vars, T.Properties.VariableNames));
ctrls = unique(T.label, "stable")';        % whatever configurations the file holds

S = table();
for c = ctrls
    Tc = T(T.label == c, :);
    if isempty(Tc), continue, end
    for v = vars
        x = Tc.(v);
        S = [S; table(c, v, mean(x), std(x), min(x), max(x), ...
             'VariableNames', ["ctrl","metric","mean","sd","min","max"])]; 
    end
end
disp(S)


eVar = "fuel_F_L100km";
if ~ismember(eVar, T.Properties.VariableNames), eVar = "E_F_kWh100km"; end
H = T(T.label=="Human", ["seed" eVar]);
if isempty(H), return, end                    % Case 2 files have no human baseline
for c = ["VTG","MPC"]
    A = T(T.label==c, ["seed" eVar]);
    P = innerjoin(A, H, "Keys","seed");           % only seeds both controllers finished
    if isempty(P), continue, end
    d = 100*(P{:,2} - P{:,3}) ./ P{:,3};
    fprintf("%s vs Human energy (seeds %s): [%s] %%  mean %.2f ± %.2f %%\n", ...
        c, mat2str(P.seed'), strjoin(compose("%.2f", d), ", "), mean(d), std(d));
end
end
