SELECT
    e.code_echantillon AS code_echantillon,
    te.libelle_type AS libelle_type
FROM echantillon e
JOIN type_echantillon te USING(id_type_echantillon)
ORDER BY code_echantillon;