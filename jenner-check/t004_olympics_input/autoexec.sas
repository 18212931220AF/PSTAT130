/* cap input rows for the captured run */
options obs=100;
/* the original script reads raw Olympics data via INFILE "/home/u63370775/..."
   (a path local to the author's SAS Studio session, not shipped in the repo).
   No other setup is needed here -- script.sas below inlines a small mock
   Olympics-shaped dataset via "infile datalines" at the exact fixed column
   positions (name @6, sex @58, age @60, sport @80, event @105, medal @160,
   day @168) the repo's own INPUT statements read from, so both the
   column-pointer and formatted INPUT styles from the repo run unmodified. */
