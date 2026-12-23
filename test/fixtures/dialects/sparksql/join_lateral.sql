-- Lateral table-valued functions
SELECT t.n
FROM (SELECT 1 AS x) AS s
CROSS JOIN LATERAL EXPLODE(ARRAY(s.x)) AS t(n);

SELECT t.n FROM s INNER JOIN LATERAL EXPLODE(s.x) AS t(n);

SELECT t.n FROM s LEFT JOIN LATERAL EXPLODE(s.x) AS t(n) ON TRUE;

SELECT s.x FROM s JOIN LATERAL EXPLODE(s.x);

-- A lateral join can refer to an earlier one
SELECT u.m
FROM s
CROSS JOIN LATERAL EXPLODE(s.x) AS t(n)
CROSS JOIN LATERAL EXPLODE(t.n) AS u(m)
WHERE u.m > 1;

-- Lateral subqueries
SELECT t.n FROM s CROSS JOIN LATERAL (SELECT s.x AS n) AS t;

SELECT t.n FROM s, LATERAL (SELECT s.x AS n) AS t;

-- LATERAL is not reserved as a table name
SELECT * FROM lateral;
