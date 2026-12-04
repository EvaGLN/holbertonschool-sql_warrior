DROP FUNCTION IF EXISTS date_fin_contrat;

DELIMITER //

CREATE FUNCTION date_fin_contrat(p_id_contrat INT)
RETURNS DATE
READS SQL DATA
BEGIN
    DECLARE v_date_fin DATE;
    SELECT DATE_ADD(date_effet, INTERVAL duree MONTH)
    INTO v_date_fin
    FROM contrats
    WHERE id = p_id_contrat;
    RETURN v_date_fin;
END //

DELIMITER ;

SELECT date_fin_contrat(1) AS date_fin;

SELECT date_fin_contrat(3) AS date_fin;

SELECT date_fin_contrat(12) AS date_fin;

SELECT
    c.id,
    v.modele,
    c.date_effet,
    c.duree,
    date_fin_contrat(c.id) AS date_fin
FROM contrats c
INNER JOIN vehicules v
    ON c.vehicule = v.id
ORDER BY c.id;

SELECT date_fin_contrat(999) AS date_fin;