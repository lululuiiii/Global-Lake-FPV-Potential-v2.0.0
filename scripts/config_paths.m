function cfg = config_paths()
% CONFIG_PATHS Central configuration for the 2025 Global Lake FPV workflow.
% Update the root paths below to match your local workstation environment.

    cfg.repo_root      = fileparts(fileparts(mfilename('fullpath')));
    cfg.data_dir       = fullfile(cfg.repo_root, 'data');
    cfg.screening_root = 'F:\2025\FPV_2025_Screening';
    cfg.merra2_dir     = 'G:\2025\MERRA2_2025';
    cfg.era5_lmlt_dir  = 'G:\2025\ERA5_Land_LMLT_2025';
    cfg.country_shp    = 'D:\era5温度\26944-main\国家边界矢量\World_countries.shp';
    cfg.fig_dir        = fullfile(cfg.screening_root, 'NC_Figures_2025');

    % Unified 2025 baseline modeling parameters
    cfg.year                 = 2025;
    cfg.hours_per_year       = 8760;      % Non-leap year
    cfg.pr_baseline          = 0.78;      % Unified performance ratio
    cfg.coverage_ratio       = 0.10;      % 10% ecological water-surface limit
    cfg.power_density_mw_km2 = 100.0;     % 100 MW per km^2 of covered water (10 MW/km^2 lake area at 10%)
    cfg.global_demand_2024_twh = 31100.0; % IEA Global Energy Review 2025 (2024 global demand)
end
