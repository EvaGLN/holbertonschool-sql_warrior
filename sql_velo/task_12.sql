SELECT
    u.nom_complet AS nom_complet,
    SUM(p.montant) AS total_depense
FROM utilisateurs u
JOIN locations l ON u.id = l.utilisateur_id
JOIN paiements p ON p.location_id = l.id
GROUP BY nom_complet
HAVING SUM(p.montant) > 10;