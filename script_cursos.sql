USE cursos;

-- Creando nuevos estudiantes
INSERT INTO estudiantes (nombre, edad) 
VALUES ('Eleanor Shellstrop', '32'),
	   ('Chidi Anagonye', '30'),
       ('Tahani Al-Jamil', '27'),
       ('Jason Mendoza', '25'),
       ('Janet Carden', '38');
       
-- Creando nuevos cursos
INSERT INTO cursos (nombre, duracion) 
VALUES ('Filosofia', '3 meses'),
	   ('Religion', '1 mes'),
       ('Sky diving', '6 meses'),
       ('Reposteria', '5 meses');

-- 	Inscribiendo a 2 cursos a Eleanor Shellstrop
INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Filosofia'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Eleanor Shellstrop')
);

INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Religion'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Eleanor Shellstrop')
);

-- Inscribiendo a 2 cursos a Chidi Anagonye
INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Filosofia'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Chidi Anagonye')
);

INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Reposteria'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Chidi Anagonye')
);

-- Inscribiendo a 2 cursos a Tahani Al-Jamil
INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Sky diving'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Tahani Al-Jamil')
);

INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Reposteria'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Tahani Al-Jamil')
);

-- Inscribiendo a 2 cursos a Jason Mendoza
INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Religion'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Jason Mendoza')
);

INSERT INTO inscripciones (cursos_id_cursos, estudiantes_id_estudiante)
VALUES (
	(SELECT id_cursos FROM cursos WHERE nombre = 'Sky diving'),
	(SELECT id_estudiante FROM estudiantes WHERE nombre = 'Jason Mendoza')
);

-- Jane no tendrá cursos asociados

-- Proyectando estudiantes y sus respectivos cursos
SELECT 
	e.nombre AS estudiante, 	
    c.nombre AS curso
FROM inscripciones i
	JOIN estudiantes e ON e.id_estudiante = i.estudiantes_id_estudiante
	JOIN cursos c ON c.id_cursos = i.cursos_id_cursos
ORDER BY e.nombre;

-- Proyectando estudiantes en Reposteria
SELECT 
	e.nombre AS estudiante
FROM inscripciones i
	JOIN estudiantes e ON e.id_estudiante = i.estudiantes_id_estudiante
	JOIN cursos c ON c.id_cursos = i.cursos_id_cursos
WHERE c.nombre = 'Reposteria';

-- Proyectando cursos de Eleanor
SELECT c.nombre AS curso
FROM inscripciones i
	JOIN estudiantes e ON e.id_estudiante = i.estudiantes_id_estudiante
	JOIN cursos c ON c.id_cursos = i.cursos_id_cursos
WHERE e.nombre = 'Eleanor Shellstrop';

-- Proyectando nombre de curso y cantidad de estudiantes
SELECT c.nombre AS curso, COUNT(i.estudiantes_id_estudiante) AS total_estudiantes
FROM cursos c
	LEFT JOIN inscripciones i ON c.id_cursos = i.cursos_id_cursos
GROUP BY c.id_cursos, c.nombre;

-- Proyectando estudiante que no está inscrito en un curso
SELECT e.nombre
FROM estudiantes e
WHERE e.id_estudiante NOT IN (
    SELECT estudiantes_id_estudiante FROM inscripciones
);
