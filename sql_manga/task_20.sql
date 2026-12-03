SELECT
    code_type,
    COUNT(code_type) AS nb_utilisations
FROM types_location
WHERE libelle = 'Retard régularisé'
GROUP BY code_type;