options obs=100; /* cap input rows for the captured run */
libname lab9 "%sysfunc(pathname(work))"; /* sample tables standing in for the original lab9 library */

data lab9.customers;
  length nr_customer 8 name surname $12;
  infile datalines dsd;
  input nr_customer name $ surname $;
  datalines;
10,Anna,Nowak
11,Jan,Kowalski
12,Ewa,Wisniewska
13,Piotr,Zielinski
14,Maria,Lis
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

