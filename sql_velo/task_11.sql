SELECT
    u.nom_complet AS nom_complet,
    COUNT(l.id) AS nombre_locations
FROM utilisateurs u
JOIN locations l ON l.utilisateur_id = u.id
GROUP BY nom_complet;