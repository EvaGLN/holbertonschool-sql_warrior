SELECT
    v.id AS id,
    v.modele AS modele,
    COUNT(DISTINCT d.debut_dep) AS nombre_total_de_trajets
FROM vehicules v
JOIN deplacements d ON d.vehicule = v.id
GROUP BY id
ORDER BY nombre_total_de_trajets DESC;