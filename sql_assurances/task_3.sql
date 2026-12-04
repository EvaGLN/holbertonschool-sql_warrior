SELECT
    v.id AS id,
    v.modele AS modele
FROM vehicules v
LEFT JOIN contrats c ON c.vehicule = v.id
WHERE c.id IS NULL;