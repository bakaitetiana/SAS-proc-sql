*c;
proc sql;
create table table9_c as
select nr_car, nr_rent_office, intck('day', input(date_rent, yymmdd10.), input(date_return, yymmdd10.))  as length_rent
from lab9.rental
where input(date_rent, yymmdd10.) between input("1/10/1998", ddmmyy10.) and input("31/12/1998", ddmmyy10.) 
order by nr_rent_office, length_rent;
quit;
