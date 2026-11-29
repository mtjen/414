/* cap input rows for the captured run */
options obs=100;

/* stand-in for M05_class_data.xlsx: two small sheets keyed by STUDENT */
libname dataLib "./";
data dataLib.MODULE00;
	input STUDENT EXPERIENCE_IN_SAS EXPERIENCE_IN_R EXPERIENCE_IN_PYTHON;
	datalines;
1 3 2 1
2 1 4 3
3 5 5 2
4 2 1 1
5 4 3 5
;
run;
data dataLib.MODULE01;
	input STUDENT STATISTICS_KNOWLEDGE;
	datalines;
1 4
2 2
3 5
4 3
5 3
;
run;
