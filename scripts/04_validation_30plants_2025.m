%% 04_validation_30plants_2025.m
% Reproduce 30-plant validation accuracy metrics (Main Text Fig. 2 & STable 6)
% directly from data/Validation30_2025_Benchmark.csv (2025 baseline, PR = 0.78).

clear; clc;
cfg = config_paths();

val_csv = fullfile(cfg.data_dir, 'Validation30_2025_Benchmark.csv');
T = readtable(val_csv, 'VariableNamingRule', 'preserve');

rep = double(T.Reported_GWh);
sim = double(T.Simulated_2025_GWh);
are = double(T.Abs_RE_Pct);
sre = double(T.Signed_RE_Pct);

% Overall metrics
R_mat   = corrcoef(rep, sim);
R_val   = R_mat(1,2);
R2_1to1 = 1 - sum((rep - sim).^2) / sum((rep - mean(rep)).^2);
med_are = median(are);
iqr_are = prctile(are, [25 75]);
med_sre = median(sre);

fprintf('=== 2025 30-Plant Validation Summary (PR = %.2f) ===
', cfg.pr_baseline);
fprintf('Pearson R       : %.4f (reported as 0.98 / 0.979)
', R_val);
fprintf('1:1 R^2         : %.4f (reported as 0.95 / 0.950)
', R2_1to1);
fprintf('Median |RE|     : %.2f%% (IQR: %.2f%% - %.2f%%)
', med_are, iqr_are(1), iqr_are(2));
fprintf('Median Signed RE: %+.2f%% (Over/Under: %d/%d)

', med_sre, sum(sre>0), sum(sre<0));

% Climate-stratified breakdown (Koppen major groups)
grps = {'A', 'B', 'D', 'C'};
fprintf('%-8s | %3s | %10s | %14s | %10s | %s
', ...
    'Group', 'n', 'Med |RE|', 'IQR (P25-P75)', 'Med SRE', 'Over/Under');
fprintf('%s
', repmat('-', 1, 68));
for i = 1:numel(grps)
    idx = strcmp(T.Koppen_Group, grps{i});
    n_g = sum(idx);
    m_a = median(are(idx));
    m_s = median(sre(idx));
    if n_g > 1
        q = prctile(are(idx), [25 75]);
        iqr_s = sprintf('%.2f-%.2f%%', q(1), q(2));
    else
        iqr_s = '--';
    end
    fprintf('%-8s | %3d | %9.2f%% | %14s | %+9.2f%% | %d/%d
', ...
        grps{i}, n_g, m_a, iqr_s, m_s, sum(sre(idx)>0), sum(sre(idx)<0));
end
