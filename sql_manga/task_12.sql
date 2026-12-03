SELECT m.titre AS titre, mk.prenom AS prenom, mk.nom AS nom, gm.signification AS signification
FROM mangas m
JOIN mangakas mk USING (code_mangaka)
JOIN genres_manga gm USING (code_genre)
WHERE signification = "Horreur";