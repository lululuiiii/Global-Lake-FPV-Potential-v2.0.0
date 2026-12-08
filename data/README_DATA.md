# Data Sources & Directory Setup

All primary datasets used in this study are publicly available. Due to file-size limits, raw multi-terabyte meteorological reanalyses and global vector layers are not hosted in this repository.

## 1. Public Raw Datasets

| Dataset | Variables | Resolution | Access URL |
| :--- | :--- | :--- | :--- |
| **MERRA-2** (`M2T1NXINT`, `M2T1NXLFO`, `M2T1NXLND`) | Surface incoming shortwave flux, land-surface albedo, surface pressure, 2-m wind (`U2M`, `V2M`) | `0.5° × 0.625°`, 1-hourly (2025, 8,760 h) | https://disc.gsfc.nasa.gov/ |
| **ERA5-Land** (FLake model) | Lake mixed-layer temperature (`lmlt`) | `9 km`, 1-hourly (2025, 8,760 h) | https://cds.climate.copernicus.eu/ |
| **HydroLAKES v1.0** | Global lake polygons, types, and surface areas (`>= 10 ha`) | Vector (1,427,688 polygons) | https://www.hydrosheds.org/products/hydrolakes |
| **Centralized PV Inventory** (Zeng et al., 2025) | Operational FPV footprints commissioned through 2025 (`n = 569`) | Vector (10 m imagery) | https://doi.org/10.1016/j.jag.2025.105005 |
| **OpenStreetMap (OSM)** | High- and medium-voltage power transmission lines | Vector (2024–2025) | https://www.openstreetmap.org/ |
| **WDPA** | Protected area boundaries (hard exclusion) | Vector (2024–2025) | https://www.protectedplanet.net/ |
| **Global Map of Accessibility** (Weiss et al., 2018) | Travel time to cities | Raster (`~1 km`) | https://malariaatlas.org/project-resources/accessibility-to-cities/ |

## 2. Included Processed Benchmark Tables

- `Op569_13Factor_Thresholds_2025.csv`: Exact 2025 nonparametric percentile thresholds (`P1`, `P10`, `P50`, `P90`, `P99`) extracted from 569 operational FPV projects (Supplementary Table 3).
- `SingleFactor_Exclusion_2025.csv`: Exact 2025 independent single-factor exclusion rates across 1,427,688 global lakes for WDPA hard exclusion, Level 2 (`P1–P99`), and Level 1 (`P10–P90`) (Supplementary Table 5 Part B).
- `Validation30_2025_Benchmark.csv`: Complete 30-plant validation inventory with WGS84 coordinates, Köppen climate zones, installed capacities, reported yields, and 2025 simulated yields under `PR = 0.78` (Supplementary Table 4).
