/* Question 10 */
DATA q10;
	SET failure;
RUN;

/* Part a */
DATA q10_a;
	SET q10;
	LENGTH isAboveTen $ 5;
	IF Count >= 10 THEN isAboveTen = 'True';
	IF Count < 10 THEN isAboveTen = 'False';
	KEEP Count isAboveTen;
RUN;

/* Part b */
DATA q10_b;
	SET q10;
	LENGTH isAboveTen $ 5;
	IF Count >= 10 THEN isAboveTen = 'True';
	ELSE isAboveTen = 'False';
	KEEP Count isAboveTen;
RUN;


