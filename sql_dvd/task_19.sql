SELECT
    LEFT(code_postal, 2) AS departement,
    civilite,
    COUNT(id) AS nb_clients
FROM clients
GROUP BY civilite, departement
ORDER BY departement, civilite;