CREATE VIEW vue_resultats_complets AS
    SELECT
        c.nom AS client,
        s.nom_site AS nom_site,
        e.code_echantillon AS code_echantillon,
        pa.nom_parametre AS nom_parametre,
        pa.unite AS unite,
        pa.seuil_reglementaire AS seuil_reglementaire,
        ra.valeur_mesuree AS valeur_mesuree,
        ra.conforme AS conforme
    FROM client c
    JOIN site s USING (id_client)
    JOIN prelevement USING (id_site)
    JOIN echantillon e USING (id_prelevement)
    JOIN analyse USING (id_echantillon)
    JOIN resultat_analyse ra USING (id_analyse)
    JOIN methode_analyse USING (id_methode)
    JOIN parametre_analyse pa USING (id_parametre);

SELECT * FROM vue_resultats_complets;