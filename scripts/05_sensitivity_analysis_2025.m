%% 05_sensitivity_analysis_2025.m
% Reproduce 2025 global FPV generation sensitivity bounds (Supplementary Fig. 2 & Note 3)
% around the 2025 baseline (4,202.9 TWh yr^-1, PR = 0.78, 10% surface coverage).

clear; clc;
cfg = config_paths();

base_gen_TWh = 4202.9; % 2025 FPV global baseline (PR = 0.78)
gpv_gen_TWh  = 4179.8; % 2025 GPV paired baseline (no water cooling)

% 1. Surface coverage ratio: 5% vs 30% (baseline 10%)
cov_lo = (0.05 / 0.10 - 1) * 100;
cov_hi = (0.30 / 0.10 - 1) * 100;

% 2. Performance ratio (PR): 0.70 vs 0.85 (baseline 0.78)
pr_lo  = (0.70 / 0.78 - 1) * 100;
pr_hi  = (0.85 / 0.78 - 1) * 100;

% 3. Minimum lake area requirement: 2.0 km^2 vs 0.1 km^2 baseline (from 2025 lake inventory)
area_lo = -10.07;

% 4. Long-term 25-year linear module degradation (0.6%/yr average -> -7.50% lifecycle)
deg_lo  = -7.50;

% 5. Cooling & albedo effect: GPV baseline (no water cooling) vs +3% enhanced cooling
cool_lo = (gpv_gen_TWh / base_gen_TWh - 1) * 100;
cool_hi = +3.00;

T_sens = table( ...
    {'Surface coverage ratio (5% vs 30%)'; ...
     'Performance ratio, PR (0.70 vs 0.85)'; ...
     'Minimum lake area (2.0 vs 0.1 km^2)'; ...
     'Long-term degradation (25-yr lifecycle)'; ...
     'Cooling & albedo (GPV vs +3% cooling)'}, ...
    [cov_lo; pr_lo; area_lo; deg_lo; cool_lo], ...
    [cov_hi; pr_hi; 0.00;    0.00;   cool_hi], ...
    'VariableNames', {'Parameter','Lower_Pct','Upper_Pct'});

fprintf('=== 2025 Global Generation Sensitivity (Baseline = %.1f TWh yr^-1) ===
', base_gen_TWh);
disp(T_sens);
