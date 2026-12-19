/* Exercise 9.4 */
proc sql;
	TITLE "Exercise 9.4";
	SELECT * FROM (SELECT *, "." AS indyk FROM (
		SELECT * FROM lab9.b INTERSECT SELECT * FROM lab9.a))
	UNION
	SELECT * FROM (SELECT *, "1" AS indyk FROM (
		SELECT * FROM lab9.b EXCEPT SELECT * FROM lab9.a))
	ORDER BY a,b,c;
quit;
