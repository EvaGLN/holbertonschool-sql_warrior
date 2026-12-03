SELECT
    m.titre,
    mk.prenom,
    mk.nom,
    mk.pays
FROM mangas m
JOIN mangakas mk USING (code_mangaka)
ORDER BY titre;