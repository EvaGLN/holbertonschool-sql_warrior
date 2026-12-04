SELECT
    *
FROM clients
WHERE civilite != 'M.' AND prenom LIKE 'A%'
ORDER BY prenom;