/* Question 2 */
DATA q9;
	SET SASHELP.HEART;
RUN;

DATA q9_b;
	SET q9;
	bmi = Weight / (Height ** 2) * 703;
	KEEP Height Weight Sex bmi;
RUN;

/* turn on ODS graphics */
ODS GRAPHICS ON;

PROC MEANS DATA = q9_b MEAN VAR RANGE MAXDEC = 2;
	CLASS SEX;
RUN;

PROC UNIVARIATE DATA = q9_b NOPRINT;
	CLASS SEX;
	HISTOGRAM BMI;
RUN;
	


