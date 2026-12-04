SELECT
    f.id AS facture_id,
    f.date_facture AS date_facture,
    c.nom AS nom,
    c.prenom AS prenom,
    SUM(tl.tarif) AS montant_total
FROM factures f
JOIN clients c ON c.id = f.client_id
JOIN locations l ON f.id = l.facture_id
JOIN types_location tl ON tl.id = l.type_location_id
GROUP BY facture_id
ORDER BY montant_total DESC;