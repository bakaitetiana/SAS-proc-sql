options obs=100; /* cap input rows for the captured run */
libname lab9 "%sysfunc(pathname(work))"; /* sample tables standing in for the original lab9 library */

data lab9.a;
  length a b $2 c 8;
  infile datalines dsd;
  input a $ b $ c;
  datalines;
x,p,1
y,q,2
z,r,3
w,s,4
;
run;

data lab9.b;
  length a b $2 c 8;
  infile datalines dsd;
  input a $ b $ c;
  datalines;
x,p,1
y,q,2
u,t,9
v,t,8
;
run;

