%% plot_NC_fig3_2025.m
% Publication-grade figure script for Main Text Fig. 3:
% Spatial distribution of 569 operational FPV water bodies (2025),
% colored by annual total solar radiation (kWh m^-2).

clear; clc; close all;
cfg = config_paths();

m2_dir  = fullfile(cfg.screening_root, 'Module2_Op569_Niche');
fig_dir = cfg.fig_dir;
if ~exist(fig_dir, 'dir'), mkdir(fig_dir); end

C_navy = [0.23 0.33 0.53];
C_land = [0.93 0.94 0.95];
C_edge = [0.78 0.80 0.83];
C_grid = [0.89 0.90 0.91];
C_txt  = [0.16 0.16 0.16];

T_op    = readtable(fullfile(m2_dir, 'Op569_Full_13Factors_2025_MatchedCountry.csv'), 'VariableNamingRule', 'preserve');
S_world = shaperead(cfg.country_shp);

op_lon = double(T_op.longitude);
op_lat = double(T_op.latitude);
op_rad = double(T_op.Rad_total_kWh);

[~, ord] = sort(op_rad, 'ascend');
op_lon = op_lon(ord); op_lat = op_lat(ord); op_rad = op_rad(ord);

in_eur  = (op_lon >= -12 & op_lon <= 32)  & (op_lat >= 35 & op_lat <= 58);
in_asia = (op_lon >= 95  & op_lon <= 145) & (op_lat >= 0  & op_lat <= 47);

cmap_rad = interp1([0 0.35 0.70 1], ...
    [0.24 0.45 0.68; 0.97 0.88 0.52; 0.91 0.52 0.24; 0.72 0.16 0.15], linspace(0,1,64));
c_lims = [1300 2200];

fig3 = figure('Units', 'centimeters', 'Position', [2 2 18.8 14.4], 'Color', 'w', 'Visible', 'off');

ax3a = axes('Parent', fig3, 'Position', [0.07 0.53 0.90 0.42]);
hold(ax3a, 'on');
draw_world_basemap(ax3a, S_world, C_land, C_edge, [-180 180], [-60 75]);
scatter(ax3a, op_lon, op_lat, 16, op_rad, 'filled', ...
    'MarkerEdgeColor', [0.28 0.22 0.18], 'LineWidth', 0.25, 'MarkerFaceAlpha', 0.88);
colormap(ax3a, cmap_rad); caxis(ax3a, c_lims);
rectangle(ax3a, 'Position', [-12 35 44 23], 'EdgeColor', C_navy, 'LineStyle', '--', 'LineWidth', 1.0);
text(ax3a, -14.5, 59.5, 'b', 'FontName', 'Arial', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_navy, 'HorizontalAlignment', 'right', 'VerticalAlignment', 'bottom');
rectangle(ax3a, 'Position', [95 0 50 47], 'EdgeColor', C_navy, 'LineStyle', '--', 'LineWidth', 1.0);
text(ax3a, 146.5, 47.0, 'c', 'FontName', 'Arial', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_navy, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'bottom');
xlim(ax3a, [-180 180]); ylim(ax3a, [-60 75]);
set(ax3a, 'XTick', -180:60:180, 'XTickLabel', {'180°','120°W','60°W','0°','60°E','120°E','180°'}, ...
    'YTick', -60:30:60, 'YTickLabel', {'60°S','30°S','0°','30°N','60°N'}, ...
    'FontName', 'Arial', 'FontSize', 8, 'Box', 'off', 'LineWidth', 0.8, 'TickDir', 'out', ...
    'XGrid', 'on', 'YGrid', 'on', 'GridColor', C_grid, 'GridAlpha', 0.7, 'XColor', C_txt, 'YColor', C_txt);
draw_clean_frame(ax3a, [-180 180], [-60 75], C_txt);
ylabel(ax3a, 'Latitude', 'FontName', 'Arial', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_txt);

cb3 = colorbar(ax3a, 'Position', [0.10 0.585 0.21 0.017], 'Orientation', 'horizontal');
cb3.FontName = 'Arial'; cb3.FontSize = 7; cb3.TickDirection = 'out'; cb3.Color = C_txt;
cb3.Ticks = [1300 1600 1900 2200]; cb3.TickLabels = {'1,300','1,600','1,900','2,200'};
title(cb3, 'Annual solar radiation (kWh m^{-2})', 'FontName', 'Arial', 'FontSize', 7.3, 'FontWeight', 'bold', 'Color', C_txt);

ax3b = axes('Parent', fig3, 'Position', [0.07 0.08 0.41 0.36]);
hold(ax3b, 'on');
draw_world_basemap(ax3b, S_world, C_land, C_edge, [-12 32], [35 58]);
scatter(ax3b, op_lon(in_eur), op_lat(in_eur), 28, op_rad(in_eur), 'filled', ...
    'MarkerEdgeColor', [0.28 0.22 0.18], 'LineWidth', 0.30, 'MarkerFaceAlpha', 0.92);
colormap(ax3b, cmap_rad); caxis(ax3b, c_lims);
text(ax3b, -10.5, 56.5, sprintf('Europe (n = %d)', sum(in_eur)), 'FontName', 'Arial', 'FontSize', 8, 'FontWeight', 'bold', 'Color', C_txt, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'top');
xlim(ax3b, [-12 32]); ylim(ax3b, [35 58]);
set(ax3b, 'XTick', -10:10:30, 'XTickLabel', {'10°W','0°','10°E','20°E','30°E'}, ...
    'YTick', 35:5:55, 'YTickLabel', {'35°N','40°N','45°N','50°N','55°N'}, ...
    'FontName', 'Arial', 'FontSize', 8, 'Box', 'off', 'LineWidth', 0.8, 'TickDir', 'out', ...
    'XGrid', 'on', 'YGrid', 'on', 'GridColor', C_grid, 'GridAlpha', 0.7, 'XColor', C_txt, 'YColor', C_txt);
draw_clean_frame(ax3b, [-12 32], [35 58], C_txt);
xlabel(ax3b, 'Longitude', 'FontName', 'Arial', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_txt);
ylabel(ax3b, 'Latitude',  'FontName', 'Arial', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_txt);

ax3c = axes('Parent', fig3, 'Position', [0.56 0.08 0.41 0.36]);
hold(ax3c, 'on');
draw_world_basemap(ax3c, S_world, C_land, C_edge, [95 145], [0 47]);
scatter(ax3c, op_lon(in_asia), op_lat(in_asia), 24, op_rad(in_asia), 'filled', ...
    'MarkerEdgeColor', [0.28 0.22 0.18], 'LineWidth', 0.25, 'MarkerFaceAlpha', 0.88);
colormap(ax3c, cmap_rad); caxis(ax3c, c_lims);
text(ax3c, 96.8, 44.8, sprintf('East & SE Asia (n = %d)', sum(in_asia)), 'FontName', 'Arial', 'FontSize', 8, 'FontWeight', 'bold', 'Color', C_txt, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'top');
xlim(ax3c, [95 145]); ylim(ax3c, [0 47]);
set(ax3c, 'XTick', 100:10:140, 'XTickLabel', {'100°E','110°E','120°E','130°E','140°E'}, ...
    'YTick', 0:15:45, 'YTickLabel', {'0°','15°N','30°N','45°N'}, ...
    'FontName', 'Arial', 'FontSize', 8, 'Box', 'off', 'LineWidth', 0.8, 'TickDir', 'out', ...
    'XGrid', 'on', 'YGrid', 'on', 'GridColor', C_grid, 'GridAlpha', 0.7, 'XColor', C_txt, 'YColor', C_txt);
draw_clean_frame(ax3c, [95 145], [0 47], C_txt);
xlabel(ax3c, 'Longitude', 'FontName', 'Arial', 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', C_txt);

annotation(fig3, 'textbox', [0.01 0.965 0.04 0.032], 'String', 'a', 'FontName', 'Arial', 'FontSize', 11, 'FontWeight', 'bold', 'EdgeColor', 'none');
annotation(fig3, 'textbox', [0.01 0.460 0.04 0.032], 'String', 'b', 'FontName', 'Arial', 'FontSize', 11, 'FontWeight', 'bold', 'EdgeColor', 'none');
annotation(fig3, 'textbox', [0.50 0.460 0.04 0.032], 'String', 'c', 'FontName', 'Arial', 'FontSize', 11, 'FontWeight', 'bold', 'EdgeColor', 'none');

base_out = fullfile(fig_dir, 'Fig3_Op569_Global_Map_2025');
exportgraphics(fig3, [base_out, '.png'], 'Resolution', 600, 'BackgroundColor', 'white');
exportgraphics(fig3, [base_out, '.pdf'], 'ContentType', 'vector', 'BackgroundColor', 'white');
close(fig3);

function draw_clean_frame(ax, xl, yl, col)
    plot(ax, [xl(1) xl(2)], [yl(2) yl(2)], '-', 'Color', col, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    plot(ax, [xl(2) xl(2)], [yl(1) yl(2)], '-', 'Color', col, 'LineWidth', 0.8, 'HandleVisibility', 'off');
end

function draw_world_basemap(ax, S, face_c, edge_c, xlims, ylims)
    for i = 1:numel(S)
        bb = S(i).BoundingBox;
        if bb(2,1) < xlims(1) || bb(1,1) > xlims(2) || bb(2,2) < ylims(1) || bb(1,2) > ylims(2)
            continue;
        end
        X = S(i).X; Y = S(i).Y;
        nan_idx = [0, find(isnan(X) | isnan(Y)), numel(X)+1];
        for j = 1:numel(nan_idx)-1
            s1 = nan_idx(j)+1; s2 = nan_idx(j+1)-1;
            if s2 - s1 >= 2
                patch(ax, X(s1:s2), Y(s1:s2), face_c, 'EdgeColor', edge_c, 'LineWidth', 0.35);
            end
        end
    end
end
