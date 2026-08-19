***Homework 3;
***Question 1;
***(a);
data work.Olympics;
infile datalines;
input day $ 168-176
	  sport $ 80-101
	  name $ 6-55
	  sex $ 58
	  age 60-61
	  event $ 105-154
	  medal $ 160-165;
datalines;
     Simone Biles                                        F 23                  Gymnastics               Individual All-Around                                  Gold    05AUG2016
     Usain Bolt                                          M 29                  Athletics                100m                                                   Gold    14AUG2016
     Katie Ledecky                                       F 19                  Swimming                 800m Freestyle                                         Gold    12AUG2016
     Michael Phelps                                      M 31                  Swimming                 4x100m Medley Relay                                    Gold    13AUG2016
     Allyson Felix                                       F 30                  Athletics                4x400m Relay                                           Gold    20AUG2016
     Kevin Durant                                        M 27                  Basketball               Team                                                   Gold    21AUG2016
;
run;
proc contents data=work.olympics;run;
***The variable day is character;

***(b);
title color=green height=6 bold justify=left 'Olympics Report in 2016';
proc print data=work.Olympics noobs N = 'Total number of the observations = ';
run;


***Question 2;
***(a);
data work.Olympics2;
infile datalines;
input @168 day date9.
	  @80 sport $22.
	  @6 name $50.
	  @58 sex $1.
	  @60 age 2.
	  @105 event $50.
	  @160 medal $6.;
datalines;
     Simone Biles                                        F 23                  Gymnastics               Individual All-Around                                  Gold    05AUG2016
     Usain Bolt                                          M 29                  Athletics                100m                                                   Gold    14AUG2016
     Katie Ledecky                                       F 19                  Swimming                 800m Freestyle                                         Gold    12AUG2016
     Michael Phelps                                      M 31                  Swimming                 4x100m Medley Relay                                    Gold    13AUG2016
     Allyson Felix                                       F 30                  Athletics                4x400m Relay                                           Gold    20AUG2016
     Kevin Durant                                        M 27                  Basketball               Team                                                   Gold    21AUG2016
;
run;

***(c);
proc contents data=work.Olympics2;
run;
***The variable day is numeric;

***(d);
options linesize=64 pageno=3 date;
title "Olympics Records Report";
proc print data=work.Olympics2;
format day mmddyy10.;
run;


***Question 4;
***(a);
proc sort data=work.Olympics2 out=Olympics2_sorted;
by sex sport medal;
run;

***(b);
title1 color=red height=5 ITALIC '2016 Summer Olympics';
title2 color=blue bold height=4 '-Subset of Team USA Medals-';
title3 color=red justify=left height=3 '(Sorted by Gender, Sport, Medal)';
proc print data=Olympics2_sorted label N="Total number of the observations = " ;
var sport event medal name;
label sex = 'Gender'
	  medal = 'Type of Medal'
	  name = 'Athlete Name';
where medal = 'Gold' or medal = 'Silver' or medal = 'Bronze';
by sex;
pageby sex;
run;
