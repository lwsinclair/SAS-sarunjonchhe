proc sql;
select Season, Name, u.Basin, BasinName, MaxWindMPH 
    from pg1_storm_summary as u inner join pg1_storm_basincodes as t
        on upcase(u.basin)=t.basin
    order by Season desc, Name;
quit;
