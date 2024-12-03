- **Location on lorenz**: /storage/shared/oceanparcels/input_data/CMEMS/NWSHELF_MULTIYEAR_PHY_004_009
- **Simulation**: [NWSHELF_MULTIYEAR_PHY_004_009](https://data.marine.copernicus.eu/product/NWSHELF_MULTIYEAR_PHY_004_009/)
- **Region**: NW European Shelf Atlantic: North (40°N 65°N, 20°W to 13°E)
- **Period**: 01/01/1993 - 31/12/2021
- **Frequency**: Daily
- **Variables**: uo, vo, thetao 
- **Horizontal resolution**: 0.111° × 0.067°
- **Vertical levels**: 24 (0 to 5000 m)
- **Grid**: rectilinear A-grid
- **Source**: https://data.marine.copernicus.eu/product/NWSHELF_MULTIYEAR_PHY_004_009/
- **Documentation**: - 
- **Used by**: Mikael Kaandorp, Darshika Manral

Note: When loading temperature along with currents, reassign the Temperature grid with Currents grid as follows:
```python 
fieldset.T.grid = fieldset.U.grid
```
This is to avoid inaccurate temperature interpolation at certain coastal locations. For e.g., without the above code location (4.004495°E, 51.867012°N) is in an ocean grid cell according to uo, vo grid and in a land cell according to thetao grid.