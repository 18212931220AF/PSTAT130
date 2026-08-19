***Question 1;
***(a);
proc freq data=hw.marketing;
run;
***There are 7 frequency tables. Yes, it represent all of variables in the data set.;

***(b);
proc freq data=hw.marketing;
	table job marital;
run;
***Job has 33 missing values, Marital has 5 missing values.;

***(c);
proc freq data=hw.marketing;
	table job*marital;
run;
***There are repeated values of divorced, married and single in Marital.;

***(d);
proc format;
	value $ marfmt 'D','divorced' = 'Divorced'
				   'M','married' = 'Married'
				   'S','single' = 'Single';
run;
proc freq data=hw.marketing;
	table job*marital;
	format marital $marfmt.;
run;
