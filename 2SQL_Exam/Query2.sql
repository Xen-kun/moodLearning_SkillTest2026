/* Return all the usernames and dates of creation of the ten (10) most recently registered users. 
Sort them by creation date in ascending order.
*/

SELECT username, created_at 
FROM ( SELECT username, created_at FROM users ORDER BY created_at DESC LIMIT 10) 
AS recent_users ORDER BY created_at ASC;