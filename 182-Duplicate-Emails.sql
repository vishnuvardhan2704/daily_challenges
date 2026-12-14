WITH UniqueEmails AS (
    SELECT MIN(id) AS first_id, email
    FROM Person
    GROUP BY email
)
SELECT distinct p.email AS Email
FROM Person p
LEFT JOIN UniqueEmails u
  ON p.id = u.first_id
WHERE u.first_id IS NULL;