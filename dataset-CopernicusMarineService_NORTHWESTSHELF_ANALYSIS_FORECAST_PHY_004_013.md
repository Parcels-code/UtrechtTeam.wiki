<!-- 1 sentence summary -->
Hydrodynamic model with tides from the North West Shelf providing temperature, salinity, currents, sea level and mixed layer depth.

- **Location on lorenz**: /storage/shared/oceanparcels/input_data/CopernicusMarineService/NORTHWESTSHELF_ANALYSIS_FORECAST_PHY_004_013 <!-- output from `pwd` -->
- **Simulation**: -
- **Region**: North-West European Shelf (46-63°N, 16°W-13°E)
- **Period**: (get SSH, U, V): 01/01/2019 - 12/11/2023; (U, V, salinity, water potential temperature): 01/09/2023-11/05/2024
- **Frequency**: 1 hour
- **Variables**: SSH: 'zos', U: 'uo', V: 'vo', salinity: 'so', potential temperature: 'thetao'
- **Vertical levels**: hybrid sigma coordinate, 51 levels
- **Grid**: Regular grid, 1.5km horizontal resolution
- **Source**: [Copernicus Marine Service](https://data.marine.copernicus.eu/product/NWSHELF_ANALYSISFORECAST_PHY_004_013/description)
- **DOI**: https://doi.org/10.48670/moi-00054
- **Documentation**: [Tonani, M., Sykes, P., King, R. R., McConnell, N., Péquignet, A.-C., O'Dea, E., Graham, J. A., Polton, J., and Siddorn, J.: The impact of a new high-resolution ocean model on the Met Office North-West European Shelf forecasting system, Ocean Sci., 15, 1133–1158,  2019](https://doi.org/10.5194/os-15-1133-2019)
- **Used by (name and/or repo)**: Meike Bos, Jimena Medina Rubio, Marc Schneiter
- **Has Parcels modulefile (in Lorenz folder)**: Yes/No
- **Links**: 
    - [User Manual](https://documentation.marine.copernicus.eu/PUM/CMEMS-NWS-PUM-004-013.pdf)

<!-- You can add free form notes here if you need. e.g., instructions on how to download (a script etc). -->
CMS dataset also contains detided ocean currents (with Doodson filter), and instantaneous surface currents with 15min temporal resolution.
Coupled to [NWS analysis & forecast wave model](https://data.marine.copernicus.eu/product/NWSHELF_ANALYSISFORECAST_WAV_004_014/description).
Atmospheric forcing from [ERA5 atmospheric reanalysis](10.24381/cds.143582cf) by [ECMWF](https://cds.climate.copernicus.eu/datasets)
<!-- See https://github.com/OceanParcels/UtrechtTeam/wiki/Available-data#adding-new-datasets for more info -->
