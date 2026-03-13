/*
- Create a new table named department_time_schedules with the following fields:
- id - integer with max 11 digits, primary key, not null, serial
- deptid - integer with max 11 digits, references departments.id
- hours - integer with max 2 digits, not null
*/

CREATE TABLE department_time_schedule(
id INT(11) NOT NULL AUTO_INCREMENT,
deptid INT(11),
hours INT(2) NOT NULL,
PRIMARY KEY (id),
FOREIGN KEY (deptid) REFERENCES departments(id)
);