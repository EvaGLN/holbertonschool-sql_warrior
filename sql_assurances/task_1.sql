SELECT
    tv.libelle AS libelle,
    tv.nbplaces AS nbplaces,
    v.modele AS modele,
    v.couleur AS couleur,
    v.immat AS immat
FROM types_vehicules tv
JOIN vehicules v ON v.type_voiture = tv.id;