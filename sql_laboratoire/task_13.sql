SELECT DISTINCT
    pa.nom_parametre AS nom_parametre,
    pa.unite AS unite,
    pa.seuil_reglementaire AS seuil_reglementaire
FROM parametre_analyse pa
JOIN methode_analyse USING (id_parametre)
JOIN analyse USING (id_methode)
JOIN resultat_analyse ra USING (id_analyse)
WHERE ra.conforme = 0;