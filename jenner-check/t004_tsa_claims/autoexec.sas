/* cap input rows for the captured run */
options obs=100;

/* stand-in for TSAClaims2002_2017.csv (the script's PROC IMPORT step is replaced by this data step) */
data tsaData;
	length Claim_Number $ 12 Claim_Type $ 40 Claim_Site $ 30 Disposition $ 30 STATE $ 2 STATENAME $ 20 COUNTY $ 20 CITY $ 20 Airport_Code $ 3 Airport_Name $ 30 Item_Category $ 30;
	informat Incident_Date Date_Received date9. Close_Amount best12.;
	input Claim_Number $ Claim_Type & $40. Claim_Site & $30. Disposition & $30. STATE $ STATENAME & $20. Incident_Date Date_Received Close_Amount Airport_Code $;
	COUNTY = "x"; CITY = "y"; Airport_Name = "Airport"; Item_Category = "Bags";
	datalines;
C001  Passenger Property Loss/Personal Injury  Checked Baggage  Approve in Full  ca  CALIFORNIA  05JAN2003  20JAN2003  50.00  LAX
C002  Property Damage  Checked Baggage  Deny  CA  california  10FEB2004  15FEB2004  0  SFO
C003  -  Checked Baggage  -  CA  CALIFORNIA  11MAR2005  01MAR2005  0  LAX
C004  Passenger Property Loss/Personal Injur  Checkpoint  Closed: Canceled  NY  NEW YORK  12APR2006  30APR2006  20.50  JFK
C005  Property Damage/Personal Injury  Other  Settle  TX  TEXAS  02MAY2007  09MAY2007  75.25  DFW
C006  Passenger Property Loss  Checkpoint  Approve in Full  CA  CALIFORNIA  14JUN2008  20JUN2008  130.00  SAN
C007  Passenger Property Loss  Checked Baggage  Deny  FL  FLORIDA  01JAN1999  05JAN2003  0  MIA
C008  Property Damage  Other  losed: Contractor Claim  CA  CALIFORNIA  09JUL2009  12JUL2009  300.00  SFO
C009  Passenger Property Loss  Checkpoint  Approve in Full  NY  NEW YORK  15AUG2010  25AUG2010  42.00  LGA
C010  Property Damage  Checked Baggage  Settle  CA  CALIFORNIA  19SEP2012  29SEP2012  88.00  LAX
C010  Property Damage  Checked Baggage  Settle  CA  CALIFORNIA  19SEP2012  29SEP2012  88.00  LAX
C011  Passenger Property Loss  Checkpoint  Deny  CA  CALIFORNIA  03OCT2015  04OCT2015  0  SAN
;
run;
