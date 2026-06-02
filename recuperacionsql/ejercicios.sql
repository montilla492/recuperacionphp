-- 2. Busca el correo electrónico del estudiante cuyo username
-- es 'CodeNinja'.
SELECT email FROM `estudiantes` WHERE username = 'CodeNinja'

-- 3. Muestra todos los cursos que tengan un precio menor a 20
-- euros.
SELECT * FROM `cursos` WHERE precio < 20

-- 4. Añade un nuevo curso a la tabla de cursos llamado
-- 'Introducción a PHP', impartido por 'Rasmus Lerdorf' y con
-- un precio de 15.99.
INSERT INTO `cursos`(`titulo`, `profesor`, `precio`) VALUES ('Introducción a PHP' , 'Rasmus Lerdorf', 15.99 )

-- 9. Agrupa los cursos por su precio para descubrir qué precios
-- se repiten en más de un curso dentro de nuestro catálogo.
SELECT precio FROM cursos GROUP BY precio
------------------
-- 12. Busca los estudiantes cuyo nombre de usuario (username)
-- termine con la palabra 'Ninja'.
SELECT username FROM `estudiantes` WHERE username like '%Ninja'

-- 13. Selecciona todos los cursos que contengan la palabra
-- 'Datos' en cualquier parte de su título.

SELECT titulo FROM `cursos` WHERE titulo LIKE '%datos%'

-- 11. Elimina de la base de datos al estudiante cuyo username
-- es 'NovatoTotal'
 DELETE FROM estudiantes WHERE `estudiantes`.`id_estudiante` = 10

-- 20. Encuentra los nombres de los estudiantes y las horas de
-- estudio dedicadas específicamente al curso 'Bases de
-- Datos con SQL'.
SELECT estudiantes.username , inscripciones.horas_estudio , cursos.titulo 
FROM cursos
INNER JOIN inscripciones
ON cursos.id_curso =  inscripciones.id_curso
INNER JOIN estudiantes
ON inscripciones.id_estudiante = estudiantes.id_estudiante
WHERE cursos.titulo = 'Bases de Datos con SQL'



--------------------------------
-- 21. Muestra los correos electrónicos (sin repetir) de los
-- estudiantes que se han inscrito a cursos que cuestan más
-- de 50 euros.
SELECT estudiantes.email, cursos.precio 
FROM estudiantes
INNER JOIN inscripciones
ON estudiantes.id_estudiante = inscripciones.id_estudiante
INNER JOIN cursos
ON inscripciones.id_curso = cursos.id_curso
WHERE cursos.precio > 50

-- 23. Encuentra los cursos impartidos por el profesor 'Alan
-- Turing'
SELECT titulo, profesor 
FROM cursos
WHERE profesor = 'Alan Turing'