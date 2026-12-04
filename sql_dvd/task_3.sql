SELECT
    *
FROM clients
WHERE code_postal LIKE '44%'
ORDER BY ville, nom;