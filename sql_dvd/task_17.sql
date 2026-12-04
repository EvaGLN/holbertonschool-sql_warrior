SELECT
    c.code_client AS code_client,
    c.nom AS nom,
    c.prenom AS prenom,
    COUNT(d.id) AS nb_dvd_loues
FROM clients c
JOIN factures f ON f.client_id = c.id
JOIN locations l ON l.facture_id = f.id
JOIN dvd d ON d.id = l.dvd_id
GROUP BY code_client
ORDER BY nb_dvd_loues DESC, nom, prenom;