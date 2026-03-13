/*
- Update the departments table to set the name value of all rows to
"moodLearning Employee" where the short name is "ML".
*/

UPDATE departments
SET name  = 'moodLearning Employee'
WHERE shortname  = 'ML';