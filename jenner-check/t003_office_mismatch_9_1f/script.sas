*9.1.f;
proc sql;
	create table table9_f as 
	select e.nr_employee, e.name, e.surname
	from lab9.employees as e
	where nr_employee in 
	(
		select r1.nr_employee_rent
		from lab9.rental as r1
		where r1.nr_rent_office ~= r1.nr_office_return
		union
		select r2.nr_employee_return
		from lab9.rental as r2
		where r2.nr_rent_office ~= r2.nr_office_return
	)
	;
quit;	
