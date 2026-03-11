--Creación de base de datos
CREATE DATABASE clinica_veterinaria;

-- Creación de tablas 
CREATE TABLE duenos (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR (100),
  direccion VARCHAR(200),
  telefono VARCHAR(20)
);

CREATE TABLE mascotas (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR (100),
  tipo VARCHAR (50),
  fecha_nacimiento DATE,
  id_dueno INTEGER,
  FOREIGN KEY (id_dueno) REFERENCES duenos (id)
      ON UPDATE CASCADE ON DELETE CASCADE

);

CREATE TABLE profesionales(
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(100),
  especialidad VARCHAR(100)
);

CREATE TABLE atenciones(
  id SERIAL PRIMARY KEY,
  fecha_atencion DATE,
  descripcion TEXT,
  id_profesional INTEGER,
  id_mascota INTEGER,
  FOREIGN KEY (id_profesional) REFERENCES profesionales(id),
  FOREIGN KEY (id_mascota) REFERENCES mascotas(id)
);

-- Ingreso de datos
INSERT INTO duenos (
  nombre, 
  direccion, 
  telefono)

VALUES
      ('Juan Pérez', 'Calle Falsa 123', '555-1234'),
      ('Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
      ('Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

INSERT INTO mascotas (nombre, tipo, fecha_nacimiento, id_dueno)
VALUES 
      ('REX', 'Perro', '2020-05-10', 1), 
      ('Luna', 'Gato', '2019-02-20', 2), 
      ('Fido', 'Perro', '2021-03-15', 3);

INSERT INTO profesionales (nombre, especialidad)
VALUES
      ('Dr. Martínez','Veterinario'),
      ('Dr. Pérez','Especialista en dermatología'),
      ('Dr. López','Cardiologo Veterinario');

INSERT INTO atenciones (fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES
      ('2025-03-01','Chequeo general', 1, 1),
      ('2025-03-05','Tratamiento dermatologico', 2, 2),
      ('2025-03-07','Consulta cardiologica', 3, 3);

-- Consultas 
SELECT 
        d.nombre,
        m.nombre 
FROM duenos AS d
INNER JOIN mascotas As m
ON d.id = m.id_dueno;

SELECT  
        a.fecha_atencion,
        a.descripcion,
        m.nombre AS mascota,
        p.nombre AS profesional,
        p.especialidad
FROM atenciones AS a 
JOIN mascotas AS n
ON a.id_mascota m.id
JOIN profesionales AS p 
ON a.id_profesional = p.id;

SELECT 
        p.nombre,
        COUNT(a.id) AS total_atenciones 
FROM profesionales p 
JOIN atenciones AS a ON p.id = id.profesional
GROUP BY p.nombre
HAVING COUNT(a.id) > 0;

UPDATE duenos
SET direccion = 'Calle 26 Febrero 789'
WHERE direccion = 'Calle 8 de Octubre 789';

DELETE FROM atenciones
WHERE id=3; 

--Transacciones y SAVEPONINT

BEGIN;
INSERT INTO mascotas (nombre, tipo, fecha_nacimiento, id_dueno)
VALUES ('Fox','Gato', '2022-05-19',1);

SAVEPOINT agregar_mascota; 

INSERT INTO atenciones (fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES 
      ('2015-03-11', 'Chequeo general', 2, 3);

SAVEPOINT agregar_atencion; 
UPDATE profesionales
SET especialidad = 'Veterninario Senior' 
WHERE id= 1;

COMMIT;