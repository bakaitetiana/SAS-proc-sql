*9.1.d;
proc sql;
	create table table9_d as
	select c.surname
	from lab9.customers as c
	where nr_customer in
	(
		select c.nr_customer
		from lab9.customers as c
		inner join lab9.rental as r on r.nr_customer=c.nr_customer
		group by c.nr_customer
		having count(*) > 1
	) 
	and nr_customer in
	(
		select r1.nr_customer
		from lab9.rental as r1, lab9.rental as r2
		where r1.nr_car <> r2.nr_car and r1.nr_customer = r2.nr_customer
	);
quit;
