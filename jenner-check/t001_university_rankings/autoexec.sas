/* cap input rows for the captured run */
options obs=100;
/* original script writes to a "home" libref; point it at a scratch
   location so the DATA step below (unmodified from the repo) runs as-is */
libname home "%sysfunc(pathname(work))";
