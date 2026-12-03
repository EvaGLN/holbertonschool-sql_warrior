SELECT
    l.id AS id,
    u.nom_complet AS nom_complet,
    v.code AS code,
    l.date_debut AS date_debut,
    l.date_fin AS date_fin,
    p.montant AS montant
FROM locations l
JOIN utilisateurs u ON u.id = l.utilisateur_id
JOIN velos v ON l.velo_id = v.id
JOIN paiements p ON l.id = p.location_id
WHERE l.id = 1;