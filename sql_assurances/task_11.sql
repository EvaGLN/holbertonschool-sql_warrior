DROP PROCEDURE IF EXISTS ajouter_employe;

DELIMITER //

CREATE PROCEDURE ajouter_employe(
    IN p_nom VARCHAR(50),
    IN p_prenom VARCHAR(50),
    IN p_num_permis VARCHAR(12)
    )
BEGIN
    DECLARE v_id INT;
    SELECT COALESCE(MAX(id), 0) + 1
    INTO v_id
    FROM employes;
    INSERT INTO employes (id, nom, prenom, num_permis)
    VALUES (v_id, UPPER(p_nom), p_prenom, p_num_permis);
END //

DELIMITER ;

CALL ajouter_employe(
    'diallo',
    'amina',
    '999888777666'
);

SELECT *
FROM employes
WHERE nom = 'DIALLO' AND prenom = 'amina';