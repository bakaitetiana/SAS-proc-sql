*9.1.h;
proc sql;
	create table ex9_1_h_1 as 
	select r.date_rent, r.date_return, r.nr_customer, r.day_price
	from lab9.rental as r
	where r.nr_car = '000003'
	;
quit;
proc sql;
	create table ex9_1_h as 
	select e.date_rent, e.date_return, c.name, c.surname
	from lab9.customers as c, ex9_1_h_1 as e
	where e.nr_customer = c.nr_customer;
quit;
