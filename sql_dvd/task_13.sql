SELECT DISTINCT
    c.nom AS nom,
    c.prenom AS prenom
FROM clients c
JOIN factures f ON f.client_id = c.id
WHERE f.date_facture BETWEEN '2006-06-01' AND '2006-06-30'
ORDER BY nom;