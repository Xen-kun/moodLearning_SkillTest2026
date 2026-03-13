/* Return the usernames, first names, last names, roles, and department names of all users who:
 - Belong to the "Admin" role; 
 - And work in the "IT" department. 
 */
 
SELECT 
    u.username, 
    u.firstname, 
    u.lastname, 
    r.name AS role_name, 
    d.name AS department_name
FROM users u
JOIN user_roles ur ON u.id = ur.userid
JOIN roles r ON ur.roleid = r.id
JOIN user_department ud ON u.id = ud.userid
JOIN departments d ON ud.deptid = d.id
WHERE r.name = 'Admin' AND d.shortname = 'IT';