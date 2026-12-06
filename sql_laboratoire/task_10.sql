SELECT
    e.code_echantillon AS code_echantillon,
    a.id_analyse AS id_analyse,
    ra.valeur_mesuree AS valeur_mesuree,
    ra.conforme AS conforme
FROM echantillon e
JOIN analyse a USING (id_echantillon)
LEFT JOIN resultat_analyse ra USING (id_analyse)
ORDER BY code_echantillon;