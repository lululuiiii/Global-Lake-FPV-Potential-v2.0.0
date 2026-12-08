%% plot_NC_sfig1_2025.m
% Publication-grade figure script for Supplementary Fig. 1:
% Box plots of wind speed, annual solar radiation, and grid distance across 569 operational FPV projects.

clear; clc; close all;
cfg = config_paths();

m2_dir  = fullfile(cfg.screening_root, 'Module2_Op569_Niche');
fig_dir = cfg.fig_dir;
if ~exist(fig_dir, 'dir'), mkdir(fig_dir); end

C_navy  = [0.23 0.33 0.53];
C_teal  = [0.00 0.63 0.53];
C_terra = [0.78 0.35 0.20];
C_sky   = [0.30 0.73 0.84];
C_grid  = [0.89 0.90 0.91];
C_txt   = [0.16 0.16 0.16];

T_op   = readtable(fullfile(m2_dir, 'Op569_Full_13Factors_2025_MatchedCountry.csv'), 'VariableNamingRule', 'preserve');
v_wspd = double(T_op.Wspd_mean_ms);  v_wspd = v_wspd(~isnan(v_wspd));
v_rad  = double(T_op.Rad_total_kWh); v_rad  = v_rad(~isnan(v_rad));
v_grid = double(T_op.Dist_power_km); v_grid = v_grid(~isnan(v_grid) & v_grid >= 0);
n_op   = height(T_op);

p99_w = prctile(v_wspd, 99); p90_w = prctile(v_wspd, 90);
p01_r = prctile(v_rad,  1);  p10_r = prctile(v_rad,  10);
p99_g = prctile(v_grid, 99); p90_g = prctile(v_grid, 90);

sfig1  = figure('Units', 'centimeters', 'Position', [2 2 18.8 7.8], 'Color', 'w', 'Visible', 'off');
xl_box = [0.18 1.82];
x_txt  = 1.77;

ax1a = axes('Parent', sfig1, 'Position', [0.08 0.16 0.24 0.74]);
hold(ax1a, 'on');
draw_env_boxplot(ax1a, 1, v_wspd, 0.34, C_sky, C_navy);
yline(ax1a, p99_w, '--', 'Color', C_terra, 'LineWidth', 1.1);
yline(ax1a, p90_w, ':',  'Color', C_navy,  'LineWidth', 1.0);
yl1 = [min(v_wspd)*0.92, max(max(v_wspd), p99_w)*1.12];
text(ax1a, x_txt, p99_w + diff(yl1)*0.02, sprintf('P99: %.2f m s^{-1}', p99_w), 'FontName', 'Arial', 'FontSize', 6.8, 'FontWeight', 'bold', 'Color', C_terra, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'bottom');
text(ax1a, x_txt, p90_w - diff(yl1)*0.02, sprintf('P90: %.2f m s^{-1}', p90_w), 'FontName', 'Arial', 'FontSize', 6.6, 'Color', C_navy, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'top');
xlim(ax1a, xl_box); ylim(ax1a, yl1);
set(ax1a, 'XTick', 1, 'XTickLabel', {sprintf('n = %d', n_op)}, 'FontName', 'Arial', 'FontSize', 8, 'Box', 'off', 'LineWidth', 0.8, 'TickDir', 'out', 'YGrid', 'on', 'GridColor', C_grid, 'GridAlpha', 0.8, 'XColor', C_txt, 'YColor', C_txt);
draw_clean_frame(ax1a, xl_box, yl1, C_txt);
ylabel(ax1a, 'Annual mean wind speed (m s^{-1})', 'FontName', 'Arial', 'FontSize', 8.2, 'FontWeight', 'bold', 'Color', C_txt);

ax1b = axes('Parent', sfig1, 'Position', [0.41 0.16 0.24 0.74]);
hold(ax1b, 'on');
draw_env_boxplot(ax1b, 1, v_rad, 0.34, [0.95 0.78 0.45], C_terra);
yline(ax1b, p01_r, '--', 'Color', C_navy,  'LineWidth', 1.1);
yline(ax1b, p10_r, ':',  'Color', C_terra, 'LineWidth', 1.0);
yl2 = [1100, max(v_rad)*1.06];
text(ax1b, x_txt, p10_r - diff(yl2)*0.018, sprintf('P10: %.2f\nkWh m^{-2}', p10_r), 'FontName', 'Arial', 'FontSize', 6.6, 'Color', C_terra, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'top');
text(ax1b, x_txt, p01_r - diff(yl2)*0.018, sprintf('P1: %.2f\nkWh m^{-2}', p01_r), 'FontName', 'Arial', 'FontSize', 6.8, 'FontWeight', 'bold', 'Color', C_navy, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'top');
xlim(ax1b, xl_box); ylim(ax1b, yl2);
set(ax1b, 'XTick', 1, 'XTickLabel', {sprintf('n = %d', n_op)}, 'FontName', 'Arial', 'FontSize', 8, 'Box', 'off', 'LineWidth', 0.8, 'TickDir', 'out', 'YGrid', 'on', 'GridColor', C_grid, 'GridAlpha', 0.8, 'XColor', C_txt, 'YColor', C_txt);
draw_clean_frame(ax1b, xl_box, yl2, C_txt);
ylabel(ax1b, 'Annual solar radiation (kWh m^{-2})', 'FontName', 'Arial', 'FontSize', 8.2, 'FontWeight', 'bold', 'Color', C_txt);

ax1c = axes('Parent', sfig1, 'Position', [0.74 0.16 0.24 0.74]);
hold(ax1c, 'on');
draw_env_boxplot(ax1c, 1, v_grid, 0.34, C_teal, C_txt);
yline(ax1c, p99_g, '--', 'Color', C_terra, 'LineWidth', 1.1);
yline(ax1c, p90_g, ':',  'Color', C_navy,  'LineWidth', 1.0);
yl3 = [-max(v_grid)*0.03, max(max(v_grid), p99_g)*1.12];
text(ax1c, x_txt, p99_g + diff(yl3)*0.02, sprintf('P99: %.2f km', p99_g), 'FontName', 'Arial', 'FontSize', 6.8, 'FontWeight', 'bold', 'Color', C_terra, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'bottom');
text(ax1c, x_txt, p90_g - diff(yl3)*0.02, sprintf('P90: %.2f km', p90_g), 'FontName', 'Arial', 'FontSize', 6.6, 'Color', C_navy, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'top');
xlim(ax1c, xl_box); ylim(ax1c, yl3);
set(ax1c, 'XTick', 1, 'XTickLabel', {sprintf('n = %d', n_op)}, 'FontName', 'Arial', 'FontSize', 8, 'Box', 'off', 'LineWidth', 0.8, 'TickDir', 'out', 'YGrid', 'on', 'GridColor', C_grid, 'GridAlpha', 0.8, 'XColor', C_txt, 'YColor', C_txt);
draw_clean_frame(ax1c, xl_box, yl3, C_txt);
ylabel(ax1c, 'Distance to transmission grid (km)', 'FontName', 'Arial', 'FontSize', 8.2, 'FontWeight', 'bold', 'Color', C_txt);

annotation(sfig1, 'textbox', [0.01 0.965 0.04 0.06], 'String', 'a', 'FontName', 'Arial', 'FontSize', 11, 'FontWeight', 'bold', 'EdgeColor', 'none');
annotation(sfig1, 'textbox', [0.34 0.965 0.04 0.06], 'String', 'b', 'FontName', 'Arial', 'FontSize', 11, 'FontWeight', 'bold', 'EdgeColor', 'none');
annotation(sfig1, 'textbox', [0.67 0.965 0.04 0.06], 'String', 'c', 'FontName', 'Arial', 'FontSize', 11, 'FontWeight', 'bold', 'EdgeColor', 'none');

base_out = fullfile(fig_dir, 'SFig1_Op569_Env_Boxplots_2025');
exportgraphics(sfig1, [base_out, '.png'], 'Resolution', 600, 'BackgroundColor', 'white');
exportgraphics(sfig1, [base_out, '.pdf'], 'ContentType', 'vector', 'BackgroundColor', 'white');
close(sfig1);

function draw_env_boxplot(ax, x, vals, w, face_c, edge_c)
    q25 = prctile(vals, 25); q50 = prctile(vals, 50); q75 = prctile(vals, 75);
    iqr_v = q75 - q25;
    w_lo = max(min(vals), q25 - 1.5 * iqr_v);
    w_hi = min(max(vals), q75 + 1.5 * iqr_v);
    out_v = vals(vals < w_lo | vals > w_hi);
    if ~isempty(out_v)
        rng(42);
        xj = x + (rand(size(out_v)) - 0.5) * 0.08;
        scatter(ax, xj, out_v, 8, [0.55 0.57 0.60], 'filled', 'MarkerFaceAlpha', 0.45, 'HandleVisibility', 'off');
    end
    plot(ax, [x x], [w_lo q25], '-', 'Color', edge_c, 'LineWidth', 0.9, 'HandleVisibility', 'off');
    plot(ax, [x x], [q75 w_hi], '-', 'Color', edge_c, 'LineWidth', 0.9, 'HandleVisibility', 'off');
    plot(ax, [x-w*0.28 x+w*0.28], [w_lo w_lo], '-', 'Color', edge_c, 'LineWidth', 0.9, 'HandleVisibility', 'off');
    plot(ax, [x-w*0.28 x+w*0.28], [w_hi w_hi], '-', 'Color', edge_c, 'LineWidth', 0.9, 'HandleVisibility', 'off');
    patch(ax, [x-w/2, x+w/2, x+w/2, x-w/2], [q25, q25, q75, q75], face_c, 'FaceAlpha', 0.70, 'EdgeColor', edge_c, 'LineWidth', 0.9, 'HandleVisibility', 'off');
    plot(ax, [x-w/2, x+w/2], [q50, q50], '-', 'Color', edge_c, 'LineWidth', 1.5, 'HandleVisibility', 'off');
end

function draw_clean_frame(ax, xl, yl, col)
    plot(ax, [xl(1) xl(2)], [yl(2) yl(2)], '-', 'Color', col, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    plot(ax, [xl(2) xl(2)], [yl(1) yl(2)], '-', 'Color', col, 'LineWidth', 0.8, 'HandleVisibility', 'off');
end
