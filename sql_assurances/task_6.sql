SELECT
    e.id AS employe,
    v.id AS vehicule,
    d.lieu AS lieu
FROM employes e
JOIN deplacements d ON d.employe = e.id
JOIN vehicules v ON v.id = d.vehicule
WHERE lieu = 'Nice';