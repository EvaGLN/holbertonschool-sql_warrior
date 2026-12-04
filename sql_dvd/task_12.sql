SELECT
    d.titre AS titre,
    r.nom AS nom,
    r.prenom AS prenom,
    r.pays AS pays,
    gf.libelle_genre AS libelle_genre
FROM dvd d
JOIN realisateurs r ON r.id = d.realisateur_id
JOIN genres_film gf ON gf.id = d.genre_id
ORDER BY titre;