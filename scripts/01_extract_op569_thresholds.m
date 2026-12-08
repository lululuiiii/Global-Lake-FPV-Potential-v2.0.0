%% 01_extract_op569_thresholds.m
% Nonparametric empirical quantile inversion (P1, P10, P50, P90, P99)
% across 13 hydro-meteorological, infrastructural, and ecological variables
% extracted from 569 operational FPV water bodies commissioned through 2025.

clear; clc;
cfg = config_paths();

op_csv = fullfile(cfg.screening_root, 'Module2_Op569_Niche', ...
    'Op569_Full_13Factors_2025_MatchedCountry.csv');
if ~isfile(op_csv)
    fprintf('Local raw Op569 CSV not found; displaying archived benchmark thresholds:
');
    disp(readtable(fullfile(cfg.data_dir, 'Op569_13Factor_Thresholds_2025.csv'), ...
        'VariableNamingRule', 'preserve'));
    return;
end

T_op = readtable(op_csv, 'VariableNamingRule', 'preserve');
fprintf('Loaded %d operational FPV water bodies (2025 baseline).
', height(T_op));

factors = {
    'T_mean_C',      'two';
    'T_max_C',       'upper';
    'T_min_C',       'two';
    'Rad_total_kWh', 'lower';
    'Wspd_mean_ms',  'upper';
    'Wspd_max_ms',   'upper';
    'Wspd_p90_ms',   'upper';
    'PS_mean_Pa',    'two';
    'PS_max_Pa',     'two';
    'PS_min_Pa',     'two';
    'Dist_power_km', 'upper';
    'Access_min',    'upper';
    'Dist_prot_m',   'lower';
};

pcts = [1, 10, 50, 90, 99];
nF = size(factors, 1);
Q = nan(nF, numel(pcts));

for i = 1:nF
    v = double(T_op.(factors{i,1}));
    v = v(~isnan(v));
    Q(i, :) = prctile(v, pcts);
end

T_out = table(factors(:,1), factors(:,2), Q(:,1), Q(:,2), Q(:,3), Q(:,4), Q(:,5), ...
    'VariableNames', {'Factor','Rule','P1','P10','P50','P90','P99'});
disp(T_out);

out_file = fullfile(cfg.screening_root, 'Final_01_13Factor_Thresholds_2025.csv');
writetable(T_out, out_file);
fprintf('Saved 13-factor empirical thresholds to: %s
', out_file);
