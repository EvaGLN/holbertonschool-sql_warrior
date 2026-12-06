SELECT
    e.code_echantillon AS code_echantillon,
    a.id_analyse AS id_analyse,
    CASE
        WHEN ra.conforme = '1' THEN 'conforme'
        WHEN ra.conforme = '0' THEN 'non conforme'
        ELSE 'en attente'
        END AS statut_resultat
FROM echantillon e
LEFT JOIN analyse a USING (id_echantillon)
LEFT JOIN resultat_analyse ra USING (id_analyse);