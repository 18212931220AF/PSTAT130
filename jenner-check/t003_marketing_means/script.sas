***Question 2;
***(a);
proc means data=hw.marketing;
run;

***(d);
proc means data=hw.marketing n mean stddev maxdec=2;
	var age duration;
run;

***(e);
proc sort data=hw.marketing out=marketing_sorted;
	by job;
run;
proc means data=marketing_sorted n mean stddev maxdec=2;
	var age duration;
	by job;
run;
