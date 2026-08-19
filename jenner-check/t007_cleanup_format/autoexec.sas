/* cap input rows for the captured run */
options obs=100;

/* original script reads an external "homework" libref (homework.cleanup) --
   a beach-cleanup log not shipped in the repo. Point "homework" at a scratch
   libref and build a small mock dataset with the columns the repo's PROC
   PRINT/FORMAT reference (date, org, location, hours, plus two more to match
   the six variables the student's own PROC CONTENTS notes describe), using
   the same location codes (FB/IP/SI) and the same 1500-unit org threshold
   the repo's custom formats are built to describe, so the FORMAT/WHERE/LABEL
   logic below runs unmodified. */
libname homework "%sysfunc(pathname(work))";

data homework.cleanup;
	length location $2 volunteer $20;
	input date : mmddyy10. org location $ hours volunteer $ bags;
	format date mmddyy10.;
	datalines;
06/04/2022 1200 FB 1.5 Ocean_Guardians 8
06/04/2022 1800 IP 3.0 Coastal_Crew 15
06/11/2022 900 SI 2.0 Beach_Buddies 6
06/11/2022 2100 FB 4.5 Green_Team 20
06/18/2022 1350 SI 1.0 Ocean_Guardians 4
06/18/2022 1600 IP 2.5 Coastal_Crew 10
06/25/2022 800 FB 0.5 Beach_Buddies 2
07/02/2022 2200 SI 3.5 Green_Team 18
07/02/2022 1400 FB 2.5 Ocean_Guardians 11
07/09/2022 1100 IP 1.5 Coastal_Crew 7
07/09/2022 1900 SI 2.0 Beach_Buddies 9
07/16/2022 1250 FB 1.0 Green_Team 5
07/16/2022 1750 SI 4.0 Ocean_Guardians 17
07/23/2022 950 IP 2.0 Coastal_Crew 8
07/23/2022 1600 FB 2.5 Beach_Buddies 12
07/30/2022 2000 SI 1.5 Green_Team 6
07/30/2022 1300 FB 3.0 Ocean_Guardians 13
;
run;
