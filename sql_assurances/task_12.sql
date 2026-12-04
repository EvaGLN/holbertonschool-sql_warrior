DROP TRIGGER IF EXISTS trg_verifier_places;

DELIMITER //

CREATE TRIGGER trg_verifier_places
BEFORE INSERT ON deplacements
FOR EACH ROW
BEGIN
    DECLARE v_nbplaces INT;
    DECLARE v_deja INT;

    SELECT tv.nbplaces
    INTO v_nbplaces
    FROM vehicules v
    JOIN types_vehicules tv ON tv.id = v.type_voiture
    WHERE v.id = NEW.vehicule;

    SELECT COUNT(*)
    INTO v_deja
    FROM deplacements
    WHERE vehicule = NEW.vehicule AND debut_dep = NEW.debut_dep AND fin_dep = NEW.fin_dep;

    IF v_deja >= v_nbplaces THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Capacite du vehicule depassee';
    END IF;
END //

DELIMITER ;

INSERT INTO deplacements VALUES
(210, 104, '2027-07-01 08:00:00', '2027-07-01 18:00:00', 'Bordeaux');

INSERT INTO deplacements VALUES
(211, 104, '2027-07-01 08:00:00', '2027-07-01 18:00:00', 'Bordeaux');

INSERT INTO deplacements VALUES
(212, 104, '2027-07-01 08:00:00', '2027-07-01 18:00:00', 'Bordeaux');

--Ne s'exécute pas car erreur levée à l'INSERT juste avant
DELETE FROM deplacements
WHERE vehicule = 104
  AND debut_dep = '2027-07-01 08:00:00'
  AND fin_dep = '2027-07-01 18:00:00'
  AND lieu = 'Bordeaux';