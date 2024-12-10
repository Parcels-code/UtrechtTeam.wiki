<!-- 1 sentence summary -->

- **Location on lorenz**: /storage/shared/oceanparcels/input_data/MatroosWaddenSea <!-- output from `pwd` -->
- **Location on gemini**: ? <!-- output from `pwd` -->
- **Simulation**: -
- **Region**: ?
- **Period**: ???? - ????
- **Frequency**: ? hours
- **Variables**: ?
- **Vertical levels**: ?
- **Grid**: ?
- **Source**: ?
- **DOI**: ?
- **Documentation**: ?
- **Used by (name and/or repo)**: ?
- **Has Parcels modulefile (in Lorenz folder)**: Yes/No
- **Links**: 
    - ?

<!-- You can add free form notes here if you need. e.g., instructions on how to download (a script etc). -->
## `.` information
This README specifies the access and history of the NetCDF files from https://matroos.rws.nl
Last modified 19. Dec 2023
Author(s) m.e.schneiter@uu.nl


### Source and authentication for data collection

The NetCDF files are available via the api https://matroos.rws.nl/direct/get_netcdf.php
Downloads require an authentication with RWS Matroos (contact e.vansebille@uu.nl)


### URL composition
```
https://matroos.rws.nl/direct/get_netcdf.php?database=maps2d&hindcast=1&zip=1&source=SET_SOURCE&analysis=SET_DATETIME
    SET_DATETIME: specifies the target time of the dataset in the format YYYYMMDDhhmm
        202312190000 for 19. Dec 2023
    SET_SOURCE: specifies the type of dataset. examples of the collected data below
        zuno4_kf for files "dcsmv6_zunov4_zuno_kf"
        dcsm6_kf for files "dcsm_v6_kf"
        swan_kuststrook_harmonie for files "swan_kuststrook"
        dcsm_fm100m_harmonie for files "dcsm7"
    description of api at https://matroos.rws.nl/direct/get_netcdf.php
    info about sources at https://matroos.rws.nl/maps2d/search
```

### Download methods

- option 1: Open URL in browser. The download starts after authentication
- option 2: wget command
    - `wget --user SET_USER --password SET_PASSWORD --content-disposition "https://matroos.rws.nl/direct/get_netcdf.php?database=maps2d&hindcast=1&zip=1&source=SET_SOURCE&analysis=SET_DATETIME"`
        - `SET_USER`: User name of Matroos authentication
        - `SET_PASSWORD`: Password of Matroos authentication


### Dates of data collection

the following table specifies the times at which the datasets have been downloaded. The timestamp format is YYYYMMDDhhmm
```
download time, dataset time, dataset name
202312151419, 202312040000, dcsmv6_zunov4_zuno_kf
202312151423, 202312040000, dcsm_v6_kf
202312151426, 202312040000, swan_kuststrook
202312151428, 202312040000, dcsm7
202312151435, 202312030000, dcsmv6_zunov4_zuno_kf
202312151440, 202312030000, dcsm_v6_kf
202312151444, 202312030000, swan_kuststrook
202312151446, 202312030000, dcsm7
202312151450, 202312020000, dcsmv6_zunov4_zuno_kf
202312151455, 202312020000, dcsm_v6_kf
202312151458, 202312020000, swan_kuststrook
202312151500, 202312020000, dcsm7
202312151509, 202312010000, dcsmv6_zunov4_zuno_kf
202312151515, 202312010000, dcsm_v6_kf
202312151518, 202312010000, swan_kuststrook
202312151520, 202312010000, dcsm7
202312151525, 202311300000, dcsmv6_zunov4_zuno_kf
202312151529, 202311300000, dcsm_v6_kf
202312151533, 202311300000, swan_kuststrook
202312151535, 202311300000, dcsm7
202312151540, 202311290000, dcsmv6_zunov4_zuno_kf
202312151546, 202311290000, dcsm_v6_kf
202312151549, 202311290000, swan_kuststrook
202312151551, 202311290000, dcsm7
202312151555, 202311280000, dcsmv6_zunov4_zuno_kf
202312151600, 202311280000, dcsm_v6_kf
202312151605, 202311280000, swan_kuststrook
202312151607, 202311280000, dcsm7
202312151614, 202311270000, dcsmv6_zunov4_zuno_kf
202312151619, 202311270000, dcsm_v6_kf
202312151622, 202311270000, swan_kuststrook
202312151625, 202311270000, dcsm7
202312151629, 202311260000, dcsmv6_zunov4_zuno_kf
202312151635, 202311260000, dcsm_v6_kf
202312151638, 202311260000, swan_kuststrook
202312151641, 202311260000, dcsm7
202312151646, 202311250000, dcsmv6_zunov4_zuno_kf
202312151651, 202311250000, dcsm_v6_kf
202312151654, 202311250000, swan_kuststrook
202312151656, 202311250000, dcsm7
202312151700, 202311240000, dcsmv6_zunov4_zuno_kf
202312151708, 202311240000, dcsm_v6_kf
202312151711, 202311240000, swan_kuststrook
202312151713, 202311240000, dcsm7
202312151718, 202311230000, dcsmv6_zunov4_zuno_kf
202312151722, 202311230000, dcsm_v6_kf
202312151725, 202311230000, swan_kuststrook
202312151727, 202311230000, dcsm7
202312180833, 202311220000, dcsmv6_zunov4_zuno_kf
202312180838, 202311220000, dcsm_v6_kf
202312180841, 202311220000, swan_kuststrook
202312180844, 202311220000, dcsm7
202312180848, 202311210000, dcsmv6_zunov4_zuno_kf
202312180852, 202311210000, dcsm_v6_kf
202312180855, 202311210000, swan_kuststrook
202312180857, 202311210000, dcsm7
202312180901, 202311200000, dcsmv6_zunov4_zuno_kf
202312180908, 202311200000, dcsm_v6_kf
202312180911, 202311200000, swan_kuststrook
202312180913, 202311200000, dcsm7
202312180918, 202311190000, dcsmv6_zunov4_zuno_kf
202312180922, 202311190000, dcsm_v6_kf
202312180925, 202311190000, swan_kuststrook
202312180927, 202311190000, dcsm7
202312180932, 202311180000, dcsmv6_zunov4_zuno_kf
202312180937, 202311180000, dcsm_v6_kf
202312180940, 202311180000, swan_kuststrook
202312180943, 202311180000, dcsm7
202312180947, 202311170000, dcsmv6_zunov4_zuno_kf
202312180952, 202311170000, dcsm_v6_kf
202312180955, 202311170000, swan_kuststrook
202312180957, 202311170000, dcsm7
202312181001, 202311160000, dcsmv6_zunov4_zuno_kf
202312181008, 202311160000, dcsm_v6_kf
202312181011, 202311160000, swan_kuststrook
202312181016, 202311160000, dcsm7
202312181020, 202311150000, dcsmv6_zunov4_zuno_kf
202312181025, 202311150000, dcsm_v6_kf
202312181028, 202311150000, swan_kuststrook
202312181031, 202311150000, dcsm7
202312181037, 202311140000, dcsmv6_zunov4_zuno_kf
202312181042, 202311140000, dcsm_v6_kf
202312181046, 202311140000, swan_kuststrook
202312181048, 202311140000, dcsm7
```

## `./Waterlevels` information

This README specifies the access and contents of the TXT files downloaded from https://matroos.rws.nl
Last modified 09. Jan 2024
Author(s) m.e.schneiter@uu.nl


### Source and authentication for data collection

The TXT files are available via the api https://matroos.rws.nl/direct/get_series.php
Downloads require an authentication with RWS Matroos (contact e.vansebille@uu.nl)


### URL composition
```
https://matroos.rws.nl/direct/get_series.php?loc=SET_LOCATION&source=observed&unit=waterlevel&tstart=SET_DATETIME_START&tstop=SET_DATETIME_STOP

    SET_DATETIME_START: specifies the target start time of the generated output in the format YYYYMMDDhhmm
    SET_DATETIME_STOP: specifies the target stop time of the generated output in the format YYYYMMDDhhmm
        202312190000 for 19. Dec 2023
    SET_LOCATION: specifies the location of observation
        info about locations at https://matroos.rws.nl/timeseries/statistics
    description of api at https://matroos.rws.nl/direct/get_series.php
```

### Download methods

- option 1: Open URL in browser. The result is displayed after authentication
- option 2: wget command
  - `wget --user SET_USER --password SET_PASSWORD --content-disposition "https://matroos.rws.nl/direct/get_series.php?loc=SET_LOCATION&source=observed&unit=waterlevel&tstart=SET_DATETIME_START&tstop=SET_DATETIME_STOP"`
    - `SET_USER`: User name of Matroos authentication
    - `SET_PASSWORD`: Password of Matroos authentication


### TXT file contents

The headers have a timestamp for the time of download and a section with metadata
The data is structured in lines with a timestamp (format YYYYMMDDhhmm) and the corresponding observed waterlevel in meters

<!-- See https://github.com/OceanParcels/UtrechtTeam/wiki/Available-data#adding-new-datasets for more info -->
