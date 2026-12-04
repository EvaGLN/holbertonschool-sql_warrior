SELECT
    v.id AS vehicule,
    COUNT(d.debut_dep) AS nb_deplacements
FROM vehicules v
JOIN deplacements d ON d.vehicule = v.id
GROUP BY vehicule
ORDER BY nb_deplacements DESC;