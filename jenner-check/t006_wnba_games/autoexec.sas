/* cap input rows for the captured run */
options obs=100;

/* original script builds "wnba" via PROC IMPORT from an external
   wnba_games.xlsx (dbms=xlsx) not shipped in the repo. Build a small mock
   WNBA-shaped dataset inline with the same column names the repo's DATA
   steps reference (date, home_team_abbr, away_team_abbr, home_team_score,
   away_team_score, home/away pregame and postgame ratings) so the win/loss
   and rating-change logic, KEEP list, and score-difference categorization
   below run unmodified. */
data wnba;
	length home_team_abbr $3 away_team_abbr $3;
	input date : mmddyy10. home_team_abbr $ away_team_abbr $ home_team_score
	      away_team_score home_team_pregame_rating home_team_postgame_rating
	      away_team_pregame_rating away_team_postgame_rating
	      home_team_winprob away_team_winprob;
	format date mmddyy10.;
	datalines;
05/06/2022 LVA CHI 93 92 1580 1591 1602 1588 0.5421 0.4579
05/08/2022 SEA MIN 85 89 1550 1541 1610 1622 0.3312 0.6688
05/10/2022 NYL LAS 71 99 1490 1470 1650 1675 0.2011 0.7989
06/02/2022 CHI ATL 88 74 1591 1605 1500 1483 0.6120 0.3880
06/15/2022 CON PHO 79 82 1520 1512 1560 1571 0.4432 0.5568
06/22/2022 DAL WAS 101 95 1470 1489 1540 1518 0.5789 0.4211
07/01/2022 IND SEA 68 90 1400 1382 1541 1560 0.1523 0.8477
07/14/2022 MIN LVA 92 87 1622 1636 1591 1578 0.6011 0.3989
07/28/2022 LAS CON 105 96 1675 1690 1512 1497 0.6987 0.3013
08/03/2022 ATL NYL 83 79 1605 1596 1470 1461 0.6203 0.3797
;
run;
