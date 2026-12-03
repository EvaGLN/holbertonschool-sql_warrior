SELECT
    u.nom_complet AS nom_complet
FROM utilisateurs u
LEFT JOIN locations l ON l.utilisateur_id = u.id
WHERE l.id IS NULL;