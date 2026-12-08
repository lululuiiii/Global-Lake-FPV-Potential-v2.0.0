%% 02_global_lake_screening_2025.m
% Hard WDPA protected-area exclusion (Dist_prot_m > 0) followed by
% nested two-tier Boolean spatial screening across 1,427,688 global lakes
% from HydroLAKES v1.0:
%   - Level 1 (Core commercial suitability):    P10-P90 empirical envelope
%   - Level 2 (General operational suitability): P1-P99 envelope (excluding L1)
%   - Level 0 (Unsuitable / Excluded):           Fails WDPA or outer P1-P99 bounds

clear; clc;
cfg = config_paths();

mat_file = fullfile(cfg.screening_root, 'Final_All_1427688_Lakes_2025.mat');
thr_file = fullfile(cfg.screening_root, 'Final_01_13Factor_Thresholds_2025.csv');

if ~isfile(mat_file) || ~isfile(thr_file)
    fprintf('Local 1.42M HydroLAKES .mat file not found; displaying archived 2025 exclusion summary:
');
    disp(readtable(fullfile(cfg.data_dir, 'SingleFactor_Exclusion_2025.csv'), ...
        'VariableNamingRule', 'preserve'));
    return;
end

S = load(mat_file);
fn = fieldnames(S);
T_all = S.(fn{1});
T_thr = readtable(thr_file, 'VariableNamingRule', 'preserve');

n_total = height(T_all);
area_km2 = double(T_all.Lake_area);
tot_area = sum(area_km2, 'omitnan');

% 1. Hard WDPA ecological exclusion (lakes intersecting protected areas have Dist_prot_m == 0)
pass_wdpa = double(T_all.Dist_prot_m) > 0;

% 2. Evaluate 13 empirical criteria (missing values treated as non-restrictive)
pass_L2 = pass_wdpa; % Outer P1-P99 envelope
pass_L1 = pass_wdpa; % Core P10-P90 envelope

for i = 1:height(T_thr)
    f    = T_thr.Factor{i};
    rule = T_thr.Rule{i};
    v    = double(T_all.(f));
    is_miss = isnan(v);

    switch rule
        case 'two'
            ok2 = is_miss | (v >= T_thr.P1(i)  & v <= T_thr.P99(i));
            ok1 = is_miss | (v >= T_thr.P10(i) & v <= T_thr.P90(i));
        case 'upper'
            ok2 = is_miss | (v <= T_thr.P99(i));
            ok1 = is_miss | (v <= T_thr.P90(i));
        case 'lower'
            ok2 = is_miss | (v >= T_thr.P1(i));
            ok1 = is_miss | (v >= T_thr.P10(i));
    end

    pass_L2 = pass_L2 & ok2;
    pass_L1 = pass_L1 & ok1;
end

% Mutually exclusive tier assignment
tier = zeros(n_total, 1, 'uint8');
tier(pass_L2 & ~pass_L1) = 2; % Level 2 (General)
tier(pass_L1)            = 1; % Level 1 (Core)

n_L1 = sum(tier == 1); a_L1 = sum(area_km2(tier == 1));
n_L2 = sum(tier == 2); a_L2 = sum(area_km2(tier == 2));
n_suit = n_L1 + n_L2;  a_suit = a_L1 + a_L2;
cap_TW = a_suit * cfg.coverage_ratio * cfg.power_density_mw_km2 / 1e6;

fprintf('=== 2025 Global Lake Screening Summary ===
');
fprintf('Total HydroLAKES evaluated : %d (%.0f km^2)
', n_total, tot_area);
fprintf('WDPA hard exclusion        : %.2f%% count | %.2f%% area
', ...
    100*mean(~pass_wdpa), 100*sum(area_km2(~pass_wdpa))/tot_area);
fprintf('Level 1 (Core, P10-P90)    : %d lakes (%.1f%%) | %.0f km^2 (%.1f%%)
', ...
    n_L1, 100*n_L1/n_suit, a_L1, 100*a_L1/a_suit);
fprintf('Level 2 (General, P1-P99)  : %d lakes (%.1f%%) | %.0f km^2 (%.1f%%)
', ...
    n_L2, 100*n_L2/n_suit, a_L2, 100*a_L2/a_suit);
fprintf('Total Suitable (L1 + L2)   : %d lakes | %.0f km^2 | %.2f TW (10%% coverage)
', ...
    n_suit, a_suit, cap_TW);
