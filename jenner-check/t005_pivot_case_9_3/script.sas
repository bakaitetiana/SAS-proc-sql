/* Exercise 9.3  */
proc sql;
	create table table9_3 as 
	select art,
	sum (case when dat="19jul06"d then quantity end) as d19jul2006,
	sum (case when dat="20jul06"d then quantity end) as d20jul2006,
	sum (case when dat="21jul06"d then quantity end) as d21jul2006,
	sum (case when dat="22jul06"d then quantity end) as d22jul2006,
	sum (case when dat="23jul06"d then quantity end) as d23jul2006,
	sum (case when dat="24jul06"d then quantity end) as d24jul2006,
	sum (case when dat="25jul06"d then quantity end) as d25jul2006,
	sum (case when dat="26jul06"d then quantity end) as d26jul2006,
	sum (case when dat="27jul06"d then quantity end) as d27jul2006,
	sum (case when dat="28jul06"d then quantity end) as d28jul2006
	from lab9.z1
	group by art
	order by art;
quit;

