SELECT
    d.titre AS titre,
    c.nom AS nom,
    c.prenom AS prenom,
    c.date_naissance AS date_naissance
FROM dvd d
JOIN genres_film gf ON gf.id = d.genre_id
JOIN locations l ON l.dvd_id = d.id
JOIN factures f ON f.id = l.facture_id
JOIN clients c ON c.id = f.client_id
WHERE gf.code_genre = 'AV' AND YEAR(c.date_naissance) BETWEEN 1960 AND 1969
ORDER BY d.titre;