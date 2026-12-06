WITH echantillons_par_client AS (
    SELECT
        c.id_client AS id_client,
        c.nom AS nom_client,
        COUNT(e.id_echantillon) AS nombre_echantillons
    FROM client c
    LEFT JOIN site USING (id_client)
    LEFT JOIN prelevement USING (id_site)
    LEFT JOIN echantillon e USING (id_prelevement)
    GROUP BY id_client
)
SELECT
    nom_client,
    nombre_echantillons
FROM echantillons_par_client
WHERE nombre_echantillons > 0
ORDER BY nombre_echantillons DESC;