CREATE DATABASE CesdeTutorias

USE CesdeTutorias

CREATE TABLE Estudiante(
    idEstudiante INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE,
    edad INT NOT NULL CHECK (edad >= 16)
)

CREATE TABLE Asignatura(
    idAsignatura INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    intensidadHoraria INT NOT NULL CHECK (intensidadHoraria > 0)
)

CREATE TABLE Calificacion(
    idCalificacion INT PRIMARY KEY IDENTITY(1,1),
    idEstudiante INT NOT NULL,
    idAsignatura INT NOT NULL,
    nota INT NOT NULL CHECK (nota >= 0 AND nota <= 5),
    FOREIGN KEY (idEstudiante) REFERENCES Estudiante(idEstudiante),
    FOREIGN KEY (idAsignatura) REFERENCES Asignatura(idAsignatura)
)

INSERT INTO Estudiante(nombre, correo, edad) VALUES
('Juan Pérez', 'juan@cesde.edu', 18),
('Ana Torres', 'ana@cesde.edu', 19),
('Carlos Gómez', 'carlos@cesde.edu', 20),
('Laura Fernández', 'laura@cesde.edu', 22),
('Miguel Rojas', 'miguel@cesde.edu', 21)

INSERT INTO Asignatura(nombre, intensidadHoraria) VALUES
('Matemáticas', 6),
('Inglés', 4),
('Programación', 8),
('Bases de Datos', 5),
('Diseño Gráfico', 6)

INSERT INTO Calificacion(idEstudiante, idAsignatura, nota) VALUES
(1, 1, 4),
(1, 2, 3),
(2, 3, 5),
(3, 4, 2),
(4, 5, 4)

ALTER TABLE Estudiante ADD telefono VARCHAR(15)

UPDATE Estudiante SET telefono = '3001234567' WHERE idEstudiante = 1

SELECT e.nombre AS Estudiante, a.nombre AS Asignatura, c.nota AS Nota
FROM Calificacion c
INNER JOIN Estudiante e ON c.idEstudiante = e.idEstudiante
INNER JOIN Asignatura a ON c.idAsignatura = a.idAsignatura
