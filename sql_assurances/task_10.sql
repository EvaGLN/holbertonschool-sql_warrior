DROP FUNCTION IF EXISTS vehicule_est_assure;

DELIMITER //

CREATE FUNCTION vehicule_est_assure(p_id_vehicule INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_assure INT;
    SELECT  EXISTS (
        SELECT 1
        FROM contrats
        WHERE vehicule = p_id_vehicule AND CURDATE() BETWEEN date_effet AND DATE_ADD(date_effet, INTERVAL duree MONTH)
    )
    INTO v_assure;
    RETURN v_assure;
END //

DELIMITER ;

SELECT vehicule_est_assure(103) AS est_assure;

SELECT vehicule_est_assure(107) AS est_assure;

SELECT vehicule_est_assure(999) AS est_assure;

SELECT
    v.id,
    v.modele,
    vehicule_est_assure(v.id) AS est_assure
FROM vehicules v
ORDER BY v.id;

SELECT
    v.id,
    v.modele,
    v.immat
FROM vehicules v
WHERE vehicule_est_assure(v.id) = 0;

SELECT
    v.id,
    v.modele,
    v.immat
FROM vehicules v
WHERE vehicule_est_assure(v.id) = 1;