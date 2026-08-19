***Part a;
proc format;
	value $locationfmt FB = 'Folly Beach'
					   IP = 'Isle of Palms'
					   SI = 'Sullivans Island';
	value orgfmt low-<1500 = 'Individual'
		  		 1500-high = 'Group';
run;

***Part b;
options date linesize=85 nonumber;
title color=blue italic height=6 justify=right 'Cleanup Hours Report';
proc print data=homework.cleanup noobs label n='Total number of observations = ';
	var date org location hours;
	where (location = 'FB' or location = 'SI') and hours <= 2.5;
	label date = 'Event Date'
		  org = 'Organization Type'
		  location = 'Location'
		  hours = 'Cleanup Hours';
	format location $locationfmt.
		   org orgfmt.
		   date MMDDYY8.;
run;


***Part c;
proc contents data=homework.cleanup;run;
***(1) There are total 17 observations in the data set.;
***(2) There are total 6 variables in the data set.;
***(3) Org is numeric variable.;
