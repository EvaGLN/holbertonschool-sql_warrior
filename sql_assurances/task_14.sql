SELECT
    a.nom AS nom,
    COUNT(c.id) AS nombre_de_contrats
FROM assureurs a
JOIN contrats c ON c.assureur = a.id
GROUP BY nom
ORDER BY nombre_de_contrats DESC
LIMIT 1;