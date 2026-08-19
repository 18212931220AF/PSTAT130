/* cap input rows for the captured run */
options obs=100;

/* original script reads an external "hw" libref (hw.marketing) built from a
   bank-marketing-style dataset that isn't shipped in the repo. Point "hw" at
   a scratch libref and build a small mock marketing dataset inline, matching
   the column names the repo's PROCs reference (job, marital, age, housing,
   duration, education, loan) so the FREQ logic below runs unmodified. */
libname hw "%sysfunc(pathname(work))";

data hw.marketing;
	length job $20 marital $10 education $20 housing $3 loan $3;
	input job $ marital $ education $ age housing $ loan $ duration;
	datalines;
admin. married university.degree 35 yes no 210
technician single high.school 28 no no 150
blue-collar divorced basic.9y 45 yes yes 95
admin. married university.degree 41 yes no 300
services single high.school 23 no no 60
management married university.degree 52 yes no 420
retired divorced basic.4y 66 no no 30
admin. single professional.course 30 yes no 180
technician married basic.9y 38 no yes 220
unemployed single illiterate 27 no no 10
blue-collar married basic.4y 49 yes yes 140
services divorced high.school 36 yes no 75
management single university.degree 33 no no 260
admin. married unknown 44 yes no 190
technician single professional.course 29 no no 130
;
run;
