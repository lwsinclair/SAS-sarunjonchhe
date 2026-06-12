options obs=100;

/* Mock pg1.storm_summary */
data pg1_storm_summary;
    infile datalines dsd;
    input Season Name :$30. Basin :$4. MaxWindMPH;
    datalines;
2018,Florence,AT,150
2018,Michael,AT,160
2018,Lane,EP,130
2017,Harvey,AT,130
2017,Maria,AT,175
2016,Matthew,AT,165
;

/* Mock pg1.storm_basincodes */
data pg1_storm_basincodes;
    infile datalines dsd;
    input Basin :$4. BasinName :$30.;
    datalines;
AT,Atlantic
EP,Eastern Pacific
CP,Central Pacific
WP,Western Pacific
;
