WITH UniqueEmails AS (
    SELECT MIN(id) AS first_id
    FROM Person
    GROUP BY email
)
DELETE p
FROM Person p
LEFT JOIN UniqueEmails u
  ON p.id = u.first_id
WHERE u.first_id IS NULL;