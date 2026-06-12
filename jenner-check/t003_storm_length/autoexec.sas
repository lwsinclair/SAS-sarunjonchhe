options obs=100;

/* Mock pg1.storm_summary using datalines - matches the column shape from the script */
data pg1_storm_summary;
    infile datalines dsd;
    input Name :$30. Basin :$4. Season Hem_EW :$1. Hem_NS :$1.
          Lat Lon MinPressure MaxWindMPH StartDate :date9. EndDate :date9.;
    format StartDate EndDate date9.;
    datalines;
Agatha,EP,1980,W,N,14.0,-91.0,932,90,10JUN1980,17JUN1980
Allen,AT,1980,W,N,15.0,-70.0,899,190,31JUL1980,11AUG1980
Bob,AT,1979,W,N,28.0,-77.0,986,80,10JUL1979,13JUL1979
Frederic,AT,1979,W,N,30.0,-88.0,943,130,28AUG1979,14SEP1979
;
