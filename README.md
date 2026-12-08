# Global-Lake-FPV-Potential (v2.0.0 — 2025 Baseline)

Code and processed benchmark tables accompanying the manuscript:

> **Global floating photovoltaics harness less than 1% of inland lake technical potential**  
> Xuanlu Ba, Wenmin Qin*, and Lunche Wang*  
> *China University of Geosciences, Wuhan 430074, China*

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24638158.svg)](https://doi.org/10.5281/zenodo.24638158)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## Overview

This repository provides the MATLAB and PVLIB workflow used to:
1. Extract nonparametric empirical deployment thresholds (`P1–P99` and `P10–P90`) across 13 hydro-meteorological, infrastructural, and ecological variables from **569 operational floating photovoltaic (FPV) projects** commissioned through 2025.
2. Perform hard **WDPA protected-area exclusion** and nested two-tier Boolean spatial screening across **1,427,688 global lakes** (HydroLAKES v1.0), identifying **83,022 suitable water bodies** (`297,753 km²`: 11,938 Level 1 core sites and 71,084 Level 2 general sites).
3. Simulate 8,760-hour (2025) coupled thermodynamic–electrical electricity generation using MERRA-2 atmospheric forcing, ERA5-Land lake mixed-layer temperatures (`lmlt`), solar-zenith-dependent open-water albedo (Taylor et al., 1996), and the PVLIB Sandia array/inverter models under a unified baseline performance ratio (`PR = 0.78`).
4. Validate point-level simulations against **30 operational FPV plants** across four major Köppen climate groups (`R = 0.98`, `R² = 0.95`, median `|RE| = 12.94%`) and run global sensitivity analyses.

## Key 2025 Baseline Results

| Metric | 2025 Baseline (`PR = 0.78`, 10% Coverage) |
| :--- | :--- |
| Operational FPV baseline | 569 water bodies (East & SE Asia: 514; Europe: 25) |
| Hard WDPA exclusion | 16.06% of global lake count; 30.30% of lake area |
| Suitable inland lakes | 83,022 lakes (`297,753 km²`) |
| — Level 1 (Core, `P10–P90`) | 11,938 lakes (14.4%), `25,912 km²` (8.7%), `0.26 TW`, `369.5 TWh yr⁻¹` |
| — Level 2 (General, `P1–P99`) | 71,084 lakes (85.6%), `271,841 km²` (91.3%), `2.72 TW`, `3,833.4 TWh yr⁻¹` |
| Global technical installed capacity | `2.98 TW` (`2,977.5 GW`) |
| Global annual generation potential | `4,202.9 TWh yr⁻¹` (13.5% of 2024 global electricity demand, 31,100 TWh) |
| Mean capacity factor (FPV vs GPV) | `16.41%` vs `16.28%` (`ΔCF = +0.12 pp`, `+23.1 TWh yr⁻¹`; 86.6% positive) |
| 30-plant validation accuracy | `R = 0.979` (`P < 0.001`), 1:1 `R² = 0.950`, median `|RE| = 12.94%` |

## Repository Structure

```text
Global-Lake-FPV-Potential/
├── README.md
├── LICENSE
├── CITATION.cff
├── .gitignore
├── data/
│   ├── README_DATA.md                        # Download instructions for all public raw datasets
│   ├── Op569_13Factor_Thresholds_2025.csv    # Empirical P1/P10/P50/P90/P99 thresholds (STable 3)
│   ├── SingleFactor_Exclusion_2025.csv       # 13-factor + WDPA exclusion rates (STable 5 Part B)
│   └── Validation30_2025_Benchmark.csv       # 30-plant validation benchmark & 2025 yields (STable 4)
└── scripts/
    ├── config_paths.m                        # Central directory & model parameter configuration
    ├── 01_extract_op569_thresholds.m         # Step 1: Nonparametric percentile threshold inversion
    ├── 02_global_lake_screening_2025.m       # Step 2: WDPA hard exclusion & 2-tier nested screening
    ├── 03_pvlib_hourly_simulation_2025.m     # Step 3: 8,760-h PVLIB thermodynamic-electrical model
    ├── 04_validation_30plants_2025.m         # Step 4: 30-plant validation & climate-stratified stats
    ├── 05_sensitivity_analysis_2025.m        # Step 5: Global generation sensitivity analysis
    └── figures/
        ├── plot_NC_fig3_2025.m               # Publication script for Main Fig. 3 (600 DPI)
        └── plot_NC_sfig1_2025.m              # Publication script for Supplementary Fig. 1 (600 DPI)
```

## System Requirements

- **MATLAB** R2022b or later (tested on Windows 10/11 64-bit)
  - Mapping Toolbox
  - Statistics and Machine Learning Toolbox
  - Parallel Computing Toolbox (optional, recommended for global 8,760-h gridded runs)
- **PVLIB for MATLAB** (Sandia National Laboratories; https://github.com/sandialabs/MATLAB_PV_LIB)

## Quick Start & Reproduction

1. **Clone the repository** and add `scripts/` and `MATLAB_PV_LIB` to your MATLAB path.
2. **Instant verification (no raw data download needed):**  
   Run `scripts/04_validation_30plants_2025.m` and `scripts/05_sensitivity_analysis_2025.m` directly using the archived benchmark tables in `data/` to reproduce the 30-plant validation metrics (`R = 0.979`, `R² = 0.950`, median `|RE| = 12.94%`, climate-stratified stats in Supplementary Table 6) and sensitivity bounds (Supplementary Fig. 2).
3. **Full global pipeline reproduction:**  
   Download the public datasets listed in `data/README_DATA.md`, update local file paths in `scripts/config_paths.m`, and execute scripts `01` through `05` sequentially.

## Citation

If you use this code or derived tables in your research, please cite our manuscript and Zenodo archive (see `CITATION.cff`).

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.
