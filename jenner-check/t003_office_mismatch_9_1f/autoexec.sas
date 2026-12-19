options obs=100; /* cap input rows for the captured run */
libname lab9 "%sysfunc(pathname(work))"; /* sample tables standing in for the original lab9 library */

data lab9.employees;
  length nr_employee 8 name surname $12 date_employment 8;
  infile datalines dsd;
  input nr_employee name $ surname $ date_employment :date9.;
  format date_employment date9.;
  datalines;
1,Adam,Mazur,01JAN1995
2,Beata,Krol,15MAR1997
3,Cezary,Wrona,01JUN1999
4,Dorota,Sikora,20SEP1998
5,Edyta,Bak,01FEB1996
;
run;

data lab9.rental;
  length nr_car $6 nr_rent_office nr_office_return nr_customer nr_employee_rent nr_employee_return 8 date_rent date_return $10 day_price 8;
  infile datalines dsd;
  input nr_car $ nr_rent_office nr_office_return nr_customer nr_employee_rent nr_employee_return date_rent $ date_return $ day_price;
  datalines;
000001,1,1,10,1,1,1998-10-05,1998-10-12,100
000002,1,2,10,2,3,1998-11-01,1998-11-20,80
000003,2,2,11,2,2,1998-12-10,1998-12-15,90
000003,2,1,12,3,1,1999-03-02,1999-03-09,90
000004,3,3,11,4,4,1999-05-14,1999-05-30,120
000005,3,1,13,4,2,1999-07-01,1999-07-08,70
000006,1,1,13,1,1,1999-09-09,1999-09-19,60
000003,2,2,10,5,5,2000-01-15,,90
000001,1,3,12,2,4,1998-06-20,1998-06-25,100
;
run;

