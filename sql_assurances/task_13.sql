SELECT
    e.id AS id,
    e.nom AS nom,
    e.prenom AS prenom
FROM employes e
LEFT JOIN deplacements d ON d.employe = e.id
WHERE d.employe IS NULL;