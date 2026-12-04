SELECT
    c.nom AS nom,
    c.prenom AS prenom,
    d.titre AS titre,
    f.date_facture AS date_facture
FROM clients c
JOIN factures f ON f.client_id = c.id
JOIN locations l ON l.facture_id = f.id
JOIN dvd d ON d.id = l.dvd_id
JOIN realisateurs r ON r.id = d.realisateur_id
WHERE r.pays = 'ALLEMAGNE' AND f.date_facture BETWEEN '2006-06-01' AND '2006-06-30'
ORDER BY nom, prenom, titre;