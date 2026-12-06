SELECT
    ma.nom_methode AS nom_methode,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, a.date_debut, a.date_fin)), 2) AS duree_moyenne_minutes
FROM methode_analyse ma
JOIN analyse a USING (id_methode)
WHERE a.statut = 'terminee'
GROUP BY nom_methode
ORDER BY duree_moyenne_minutes DESC;