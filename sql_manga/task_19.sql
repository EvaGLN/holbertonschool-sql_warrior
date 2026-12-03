SELECT
    m.num_manga,
    m.titre,
    m.prix_base,
    g.signification
FROM mangas m
JOIN genres_manga g ON g.code_genre = m.code_genre
WHERE g.signification = 'Horreur';

UPDATE mangas
JOIN genres_manga g USING (code_genre)
SET prix_base = prix_base + 0.2
WHERE g.signification = 'Horreur';

SELECT
    m.num_manga,
    m.titre,
    m.prix_base,
    g.signification
FROM mangas m
JOIN genres_manga g ON g.code_genre = m.code_genre
WHERE g.signification = 'Horreur';