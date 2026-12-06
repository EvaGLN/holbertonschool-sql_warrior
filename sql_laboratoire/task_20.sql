SELECT
    a.id_analyse AS id_analyse,
    e.code_echantillon AS code_echantillon,
    TIMESTAMPDIFF(MINUTE, a.date_debut, a.date_fin) AS duree_minutes,
    RANK() OVER(ORDER BY TIMESTAMPDIFF(MINUTE, a.date_debut, a.date_fin) DESC) AS rang_duree
FROM analyse a
JOIN echantillon e USING (id_echantillon)
WHERE a.statut = 'terminee';