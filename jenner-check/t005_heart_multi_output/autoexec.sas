/* cap input rows for the captured run */
options obs=100;

/* original script reads an external "hw" libref (hw.heart) -- a classic
   teaching dataset of shock-trauma patients (Patient, Survive, Arterial,
   Shock, Cardiac, Urinary, Heart, bill) that isn't shipped in the repo.
   Point "hw" at a scratch libref and build a small mock dataset with the
   same columns and the same SHOCK category values ('BACTER', 'CARDIO',
   'HYPOVOL', 'NEURO', 'NONSHOCK', 'OTHER') the repo's DATA step branches
   on, so the multi-dataset OUTPUT logic, RETAIN/sum-statement accumulator,
   BY-group first./last. logic, and the three-year bill projection loop all
   run unmodified below. */
libname hw "%sysfunc(pathname(work))";

data hw.heart;
	length Shock $8;
	input Patient Survive Arterial Shock $ Cardiac Urinary Heart bill;
	datalines;
1 1 88 BACTER 2 1 78 4200
2 0 72 BACTER 1 0 65 5100
3 1 95 BACTER 3 1 82 3900
4 1 110 CARDIO 2 1 90 6200
5 0 84 CARDIO 1 0 70 5800
6 1 101 CARDIO 3 1 95 4700
7 1 92 CARDIO 2 1 80 5000
8 1 76 HYPOVOL 1 1 60 3300
9 0 68 HYPOVOL 0 0 55 4100
10 1 89 HYPOVOL 2 1 72 3600
11 0 130 HYPOVOL 3 1 100 6800
12 1 99 NEURO 2 1 85 4400
13 1 87 NONSHOCK 1 1 66 2900
14 0 91 NONSHOCK 2 0 74 3100
15 1 79 OTHER 1 1 62 3700
16 1 94 OTHER 2 1 77 4000
17 0 83 OTHER 1 0 68 4500
18 1 100 OTHER 3 1 88 5200
19 1 96 OTHER 2 1 81 4900
20 1 73 BACTER 1 1 59 3500
;
run;
