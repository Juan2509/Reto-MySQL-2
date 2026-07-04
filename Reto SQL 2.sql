CREATE DATABASE IF NOT EXISTS reto;
USE reto;

CREATE TABLE IF NOT EXISTS notas(
	id_nota INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT,
    asignatura VARCHAR(50),
    nota DECIMAL(3,1)
);

INSERT INTO notas(id_estudiante, asignatura, nota)
VALUES
(1, 'Matemáticas', 4.5),
(1, 'Inglés', 5.0),
(1, 'Español', 3.8),

(2, 'Matemáticas', 2.6),
(2, 'Español', 2.9),
(2, 'Inglés', 3.0),

(3, 'Español', 4.0),
(3, 'Matemáticas', 5.0),
(3, 'Inglés', 3.7);

DELIMITER //

CREATE FUNCTION clasificar_desempenio(idEst INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN

	DECLARE promedio DECIMAL(4,2);
    
    SELECT AVG(nota)
    INTO promedio
    FROM notas
    WHERE id_estudiante = idEst;
    
    IF promedio < 3 THEN
		RETURN 'Bajo';
        
	ELSEIF promedio <= 4 THEN
		RETURN 'Aceptable';
        
	ELSE
		RETURN 'Sobresaliente';
        
	END IF;
    
END //

DELIMITER ;

SELECT clasificar_desempenio(1);
    
