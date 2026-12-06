SELECT
    c.nom AS nom,
    COUNT(e.id_echantillon) AS nombre_echantillons
FROM client c
LEFT JOIN demande_analyse USING (id_client)
LEFT JOIN prelevement USING (id_demande)
LEFT JOIN echantillon e USING (id_prelevement)
GROUP BY nom
ORDER BY nombre_echantillons DESC, nom;