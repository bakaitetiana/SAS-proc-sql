options obs=100; /* cap input rows for the captured run */
libname lab9 "%sysfunc(pathname(work))"; /* sample tables standing in for the original lab9 library */

data lab9.z1;
  length art $4 dat quantity 8;
  infile datalines dsd;
  input art $ dat :date9. quantity;
  format dat date9.;
  datalines;
A100,19JUL2006,5
A100,20JUL2006,3
A100,19JUL2006,2
A200,21JUL2006,7
A200,28JUL2006,1
A300,23JUL2006,4
;
run;

