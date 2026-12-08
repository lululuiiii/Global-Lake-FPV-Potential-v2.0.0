%% 03_pvlib_hourly_simulation_2025.m
% Coupled 8,760-hour (2025) thermodynamic-electrical FPV & GPV simulation
% using Sandia PVLIB (First Solar FS-272 module + SMA STP30000TL-US-10 inverter),
% DISC irradiance decomposition, ERA5-Land lake mixed-layer temperature (lmlt),
% Taylor et al. (1996) solar-zenith-dependent open-water albedo, and unified PR = 0.78.
%
% Reference for open-water dynamic albedo:
%   Taylor, J. P. et al. Q. J. R. Meteorol. Soc. 122, 839-861 (1996).

function res = simulate_site_2025(lat, lon, utc_time, ghi, t_air_C, t_water_C, ...
                                  wspd_2m, ps_Pa, land_albedo, pr)
% SIMULATE_SITE_2025 Hourly 2025 simulation for a single lake/plant location.
%   Inputs (8760x1 vectors):
%     ghi         - Surface incoming shortwave flux (W m^-2) from MERRA-2
%     t_air_C     - 2-m air temperature (deg C) from MERRA-2 (for GPV baseline)
%     t_water_C   - Lake mixed-layer temperature (deg C) from ERA5-Land (for FPV)
%     wspd_2m     - 2-m wind speed (m s^-1) from MERRA-2
%     ps_Pa       - Surface atmospheric pressure (Pa) from MERRA-2
%     land_albedo - Hourly land-surface albedo from MERRA-2 (for GPV baseline)
%     pr          - Unified system performance ratio (default: 0.78)

    if nargin < 10 || isempty(pr), pr = 0.78; end

    % 1. Optimal latitude-dependent tilt angle constrained to [10, 40] deg
    tilt = min(max(abs(lat) * 0.87 + 3.1, 10), 40);
    surf_az = 180;
    if lat < 0, surf_az = 0; end

    % 2. Solar position & DISC GHI -> DNI/DHI decomposition
    Location = pvl_makelocationstruct(lat, lon, 0);
    Time     = pvl_maketimestruct(datenum(utc_time), 0);
    [SunAz, ~, AppSunEl] = pvl_ephemeris(Time, Location, ps_Pa, t_air_C);
    zenith = 90 - AppSunEl;

    doy = day(utc_time, 'dayofyear');
    [DNI, ~] = pvl_disc(ghi, zenith, doy, ps_Pa);
    DHI = max(ghi - DNI .* max(cosd(zenith), 0), 0);

    % 3. Dynamic open-water albedo (Taylor et al., 1996) vs MERRA-2 land albedo
    cos_z = max(cosd(zenith), 0);
    albedo_water = 0.037 ./ (1.1 .* (cos_z .^ 1.4) + 0.15);
    albedo_water(zenith >= 90) = 0.06;
    albedo_land = min(max(land_albedo, 0.05), 0.90);

    % 4. Plane-of-array (POA) irradiance (FPV vs GPV)
    AOI = pvl_getaoi(tilt, surf_az, zenith, SunAz);
    AMa = pvl_absoluteairmass(pvl_relativeairmass(zenith), ps_Pa);

    POA_beam = max(DNI .* cosd(AOI), 0);
    POA_sky  = pvl_isotropicsky(tilt, DHI);
    POA_gnd_fpv = pvl_grounddiffuse(tilt, ghi, albedo_water);
    POA_gnd_gpv = pvl_grounddiffuse(tilt, ghi, albedo_land);

    E_poa_fpv = POA_beam + POA_sky + POA_gnd_fpv;
    E_poa_gpv = POA_beam + POA_sky + POA_gnd_gpv;

    % 5. Load Sandia module (First Solar FS-272) & inverter (SMA STP30000TL-US-10)
    Module   = pvl_sapmmoduledb(123, 'SandiaModuleDatabase_20120925.xlsx');
    Inverter = pvl_snlinverterdb('SMA_America__STP30000TL_US_10__480V_', ...
                                 'SandiaInverterDatabase_20120925.xlsx');
    % Array block configuration (C_base = 0.032 MW)
    Ns = 10; Np = 44; C_base_W = Ns * Np * Module.Impo * Module.Vmpo;

    % 6. Thermal modeling & Sandia electrical conversion
    a_fpv = -3.56; b_fpv = -0.075; dT = 3; % Open-rack water-cooled convection
    a_gpv = -3.47; b_gpv = -0.0594;

    Tcell_fpv = t_water_C + E_poa_fpv .* exp(a_fpv + b_fpv .* wspd_2m) + dT .* (E_poa_fpv ./ 1000);
    Tcell_gpv = t_air_C   + E_poa_gpv .* exp(a_gpv + b_gpv .* wspd_2m) + dT .* (E_poa_gpv ./ 1000);

    SF = 0.98; % Constant soiling factor
    Ee_fpv = pvl_calcparams_sapm_eff(POA_beam, POA_sky + POA_gnd_fpv, AMa, AOI, Module) * SF;
    Ee_gpv = pvl_calcparams_sapm_eff(POA_beam, POA_sky + POA_gnd_gpv, AMa, AOI, Module) * SF;

    DC_fpv = pvl_sapm(Module, Ee_fpv, Tcell_fpv);
    DC_gpv = pvl_sapm(Module, Ee_gpv, Tcell_gpv);

    AC_fpv = max(pvl_snlinverter(Inverter, DC_fpv.Vmp * Ns, DC_fpv.Pmp * Ns * Np), 0) * pr;
    AC_gpv = max(pvl_snlinverter(Inverter, DC_gpv.Vmp * Ns, DC_gpv.Pmp * Ns * Np), 0) * pr;

    % 7. Annual Capacity Factors (%) and Net Cooling Gain (pp)
    T_hrs = numel(ghi); % 8,760 h for 2025
    res.CF_FPV_pct    = (sum(AC_fpv, 'omitnan') / (C_base_W * T_hrs)) * 100;
    res.CF_GPV_pct    = (sum(AC_gpv, 'omitnan') / (C_base_W * T_hrs)) * 100;
    res.Delta_CF_pp   = res.CF_FPV_pct - res.CF_GPV_pct;
end
