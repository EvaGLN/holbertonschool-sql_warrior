SELECT
    s.nom_site AS nom_site,
    s.ville AS ville,
    s.type_site AS type_site,
    c.nom AS client
FROM site s
JOIN client c USING(id_client)
ORDER BY client, nom_site;