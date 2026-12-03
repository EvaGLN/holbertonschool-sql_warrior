SELECT
    v.code AS code,
    COUNT(l.id) AS total_locations
FROM velos v
LEFT JOIN locations l ON l.velo_id = v.id
GROUP BY code
ORDER BY total_locations DESC;