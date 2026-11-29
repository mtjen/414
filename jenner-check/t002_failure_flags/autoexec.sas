/* cap input rows for the captured run */
options obs=100;

/* stand-in for SASHELP.FAILURE: same Count column, a handful of rows around the threshold */
data failure;
	input Process $ Count;
	datalines;
Fire 4
Pump 10
Weld 9
Seal 25
Gear 10
Belt 1
;
run;
