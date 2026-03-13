/*
- Create a query that displays the user's first name, last name, email, role shortname, and department name.
*/

SELECT 
	u.firstname, 
	u.lastname, 
	u.email, 
	r.shortname AS role_shortname, 
	d.name AS department_name
FROM users u
JOIN user_roles ur ON u.id = ur.userid
JOIN roles r ON ur.roleid = r.id
JOIN user_department ud ON u.id = ud.userid
JOIN departments d ON ud.deptid = d.id;
