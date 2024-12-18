Within the OceanParcels group we have made some datasets available on LORENZ and GEMINI to use as input for Parcels simulations. Here they are listed with a brief description. For more detailed metadata, follow the links to the respective metadata pages.

If you use a dataset, please add yourself to the "users" section in the page for the dataset. When making changes to any of the datasets, make sure that the metadata is up to date.

To add new datasets, see the section on [adding new datasets](#adding-new-datasets).

If you're on LORENZ, you can look at the readme in a folder to find the link to the metadata page for that dataset. You can also do `cd /storage/shared/oceanparcels/input_data/` and `find . -maxdepth 4 -name README.txt | xargs -I{} sh -c 'echo "{}: $(cat {})"'` to get a list of all datasets with their metadata links.

## Velocity data
  - **GlobCurrent**
    - [GlobCurrent v2p0](https://github.com/OceanParcels/UtrechtTeam/wiki/GlobCurrent-v2p0)
    - [GlobCurrent v3p0](https://github.com/OceanParcels/UtrechtTeam/wiki/GlobCurrent-v3p0)
  - [eNATL60](https://github.com/OceanParcels/UtrechtTeam/wiki/eNATL60)
  - **CMEMS**
    - [SMOC](https://github.com/OceanParcels/UtrechtTeam/wiki/SMOC) Global Surface Currents (analysis), Tides (model) and Stokes drift (analysis) 01/04/2016 - 31/08/2020
    - [PSY4QV3R1](https://github.com/OceanParcels/UtrechtTeam/wiki/PSY4QV3R1) Global Surface Velocities (analysis) 07/2019
  - [NEMO-MEDUSA 1/12](https://github.com/OceanParcels/UtrechtTeam/wiki/NEMO-MEDUSA-0.083-ocean) Global 3D Ocean model 01/05/2000 - 31/12/2010
  - [NEMO-CMCC 1/16](https://github.com/OceanParcels/UtrechtTeam/wiki/NEMO16_CMCC) Atlantic Ocean 3D Ocean model 01/01/2009 - 31/12/2018
  - [LLC4320_Galapagos](https://github.com/OceanParcels/UtrechtTeam/wiki/LLC4320) Eastern Pacific
  - [HYCOM GOFS 3.1](https://github.com/OceanParcels/UtrechtTeam/wiki/HYCOM) Global Surface Velocities (analysis) 01/01/2004 - 05/04/2013

## Other Ocean Fields
  - [NEMO-MEDUSA BioGeoChemistry 1/12](https://github.com/OceanParcels/UtrechtTeam/wiki/NEMO-MEDUSA-0.083-biogeochemistry)

## UNCATEGORIZED (please fill metadata and categorize)

- [CopernicusMarineService/GLOBAL_ANALYSIS_FORECAST_PHY_001_024_SMOC](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-CopernicusMarineService_GLOBAL_ANALYSIS_FORECAST_PHY_001_024_SMOC)
- [CopernicusMarineService/NORTHWESTSHELF_ANALYSIS_FORECAST_PHY_004_013](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-CopernicusMarineService_NORTHWESTSHELF_ANALYSIS_FORECAST_PHY_004_013)
- [CopernicusMarineService/NORTHWESTSHELF_ANALYSIS_FORECAST_WAV_004_014](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-CopernicusMarineService_NORTHWESTSHELF_ANALYSIS_FORECAST_WAV_004_014)
- [CESM/Hist_LR](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-CESM_Hist_LR)
- [CESM/PI-control_LR](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-CESM_PI-control_LR)
- [CESM/iHESP_HR_CESM](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-CESM_iHESP_HR_CESM)
- [ERA5](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-ERA5)
- [ESA_WorldOceanCirculation/NorthAtlantic](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-ESA_WorldOceanCirculation_NorthAtlantic)
- [ESA_WorldOceanCirculation/TropicalAtlantic](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-ESA_WorldOceanCirculation_TropicalAtlantic)
- [FES2014Data](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-FES2014Data)
- [GlobalFishingWatch](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-GlobalFishingWatch)
- [InternalTidalMixing](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-InternalTidalMixing)
- [LLC4320_Galapagos](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-LLC4320_Galapagos)
- [MITgcm_Channel](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-MITgcm_Channel)
- [MOi](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-MOi)
- [MatroosWaddenSea](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-MatroosWaddenSea)
- [Miron_etal_2020](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-Miron_etal_2020)
- [NEMO-MEDUSA](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-NEMO-MEDUSA)
- [NEMO16_CMCC](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-NEMO16_CMCC)
- [NEMO4p2_CMCC](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-NEMO4p2_CMCC)
- [NEMO_Ensemble](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-NEMO_Ensemble)
- [NorKyst](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-NorKyst)
- [eNATL60](https://github.com/OceanParcels/UtrechtTeam/wiki/dataset-eNATL60)

## TODO
  - [CESM](https://github.com/OceanParcels/UtrechtTeam/wiki/CESM) Arctic? Daan? 
  - **CMEMS**
    - [CERSAT-GLO-BLENDED_WIND]() Steffie
    - [CERSAT-GLO-BLENDED_WIND REP]()
    - [CMEMS-GLORYS12V1-Arctic]() Daan?
    - [Eddy accumulation data]()  Mariana?
    - [GLOBAL_ANALYSIS_FORECAST_PHY_001_024]() Erik?
    - [GLOBAL_ANALYSIS_FORECAST_PHY_001_024_OLD]() Erik?
    - [GLOBAL_ANALYSIS_FORECAST_WAV_001_027]() Erik?
    - [GLOBAL_REANALYSIS_PHY_001_030]() Erik?
    - [GLOBAL_REANALYSIS_PHY_001_030_monthly]() Erik?
    - [GLOBAL_REANALYSIS_WAV_001_032_NWSHELF_Stokes]() Mikael?
    - [GLOBAL_REANALYSIS_WAV_001_032_NWSHELF_VHMO]() Mikael?
    - [NWSHELF_MULTIYEAR_PHY_004_009]() Mikael?
  - [Globcurrent PlasticTides](https://github.com/OceanParcels/UtrechtTeam/wiki/GlobCurrent-PlasticTides) Miriam?
  - [FES PlasticTides](https://github.com/OceanParcels/UtrechtTeam/wiki/FES-PlasticTides) Miriam?
  - [MITgcm]() Daan 
  - [MITgcm4km](https://github.com/OceanParcels/UtrechtTeam/wiki/MITgcm4km) Steffie
  - [DriftingBuoys]() Erik
  - [ERA5 NW shelf Wind]() Mikael?
  - [FES velocities + tides]() Mikael? Miriam?
  - [NEMO-MEDUSA 1/4](https://github.com/OceanParcels/UtrechtTeam/wiki/NEMO-MEDUSA-0.25-ocean) Global 3D Ocean model 01/04/2013 - 31/12/2015
  - [Global Fishing Watch]() 01/01/2012 - 31/12/2016 Mikael?
  - [SKIMulator]() Global 2D velocities Erik
  - **WaveWatch3**
    - [CFSR]() 01/1990 - 12/2016 Steffie
    - [ECMWF]() 01/2010 - 02/2019 
  - [WorldOceanAtlas]() Erik

## Adding new datasets
To add a new dataset, follow these steps:

1. Create a new page with a suitable title, and fill out the template below. If a field isn't relevant or is unknown, you can put `-` or `?` respectively. Feel free to add additional information below as needed.

```markdown
<!-- 1 sentence summary -->

- **Location on lorenz**: /path/on/lorenz/ <!-- output from `pwd` -->
- **Simulation**: -
- **Region**: Global
- **Period**: YYYY - YYYY
- **Frequency**: x hours
- **Variables**: 'eastward_eulerian_current_velocity', 'northward_eulerian_current_velocity'
- **Vertical levels**: Surface
- **Grid**: x degree
- **Source**: 'http://www.example.com/data_source'
- **DOI**: 'https://doi.org/example'
- **Documentation**: 'http://www.example.com/data_source'
- **Used by (name and/or repo)**: John Doe (in https://github.com/.../repo), Jane Doe
- **Has Parcels modulefile (in Lorenz folder)**: Yes/No
- **Links**: 
    - https://example.com/additional-link

<!-- You can add free form notes here if you need. e.g., instructions on how to download (a script etc). -->

<!-- See https://github.com/OceanParcels/UtrechtTeam/wiki/Available-data#adding-new-datasets for more info -->
```

2. Add the new dataset to the list above, linking to the new page.
3. Add a `README.txt` file in new dataset folders on Gemini and Lorenz. **This README on the servers should only contain the link to the newly created wiki page**. This is important to ensure that information stays up-to-date, and all information is centralised in one place.
