data storm_length;
    set pg1_storm_summary;
    drop Hem_EW Hem_NS Lat Lon;
    /* Add assignment statement - number of days between StartDate and EndDate */
    StormLength=EndDate-StartDate;
run;

proc print data=storm_length;
    var Name Basin Season MinPressure MaxWindMPH StartDate EndDate StormLength;
run;
