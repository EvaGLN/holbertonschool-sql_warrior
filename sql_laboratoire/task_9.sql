SELECT
    a.id_analyse AS id_analyse,
    e.code_echantillon AS code_echantillon,
    ma.nom_methode AS nom_methode,
    a.statut AS statut
FROM analyse a
JOIN echantillon e USING (id_echantillon)
JOIN methode_analyse ma USING (id_methode)
ORDER BY id_analyse;