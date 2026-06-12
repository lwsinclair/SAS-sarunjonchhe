data front rear;
    set sashelp.cars;
    if DriveTrain="Front" then do;
        DriveTrain="FWD";
        output front;
        end;
    else if DriveTrain='Rear' then do;
        DriveTrain="RWD";
        output rear;
        end;
run;

proc freq data=front;
    tables DriveTrain;
    title "Front-Wheel Drive Cars (relabeled FWD)";
run;

proc freq data=rear;
    tables DriveTrain;
    title "Rear-Wheel Drive Cars (relabeled RWD)";
run;
title;
