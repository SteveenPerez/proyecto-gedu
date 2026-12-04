CREATE DATABASE IF NOT EXISTS gedu_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE gedu_db;

CREATE TABLE roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_rol INT NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    correo VARCHAR(120) NOT NULL UNIQUE,
    contrasena_hash VARCHAR(255) NOT NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_rol FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
);

CREATE TABLE estudiantes (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL UNIQUE,
    codigo_estudiante VARCHAR(20) NOT NULL UNIQUE,
    acudiente VARCHAR(120) NOT NULL,
    CONSTRAINT fk_estudiantes_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
);

CREATE TABLE docentes (
    id_docente INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL UNIQUE,
    especialidad VARCHAR(100) NOT NULL,
    CONSTRAINT fk_docentes_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
);

CREATE TABLE cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre_curso VARCHAR(50) NOT NULL,
    anio_lectivo YEAR NOT NULL,
    UNIQUE KEY uk_curso_anio (nombre_curso, anio_lectivo)
);

CREATE TABLE asignaturas (
    id_asignatura INT AUTO_INCREMENT PRIMARY KEY,
    id_curso INT NOT NULL,
    id_docente INT NOT NULL,
    nombre_asignatura VARCHAR(80) NOT NULL,
    CONSTRAINT fk_asignaturas_curso FOREIGN KEY (id_curso) REFERENCES cursos(id_curso),
    CONSTRAINT fk_asignaturas_docente FOREIGN KEY (id_docente) REFERENCES docentes(id_docente)
);

CREATE TABLE matriculas (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT NOT NULL,
    id_curso INT NOT NULL,
    fecha_matricula DATE NOT NULL,
    estado_matricula ENUM('Activa', 'Retirada') NOT NULL DEFAULT 'Activa',
    UNIQUE KEY uk_estudiante_curso (id_estudiante, id_curso),
    CONSTRAINT fk_matriculas_estudiante FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
    CONSTRAINT fk_matriculas_curso FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

CREATE TABLE calificaciones (
    id_calificacion INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT NOT NULL,
    id_asignatura INT NOT NULL,
    periodo TINYINT NOT NULL,
    nota DECIMAL(3,2) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_nota_periodo (id_matricula, id_asignatura, periodo),
    CONSTRAINT chk_rango_nota CHECK (nota >= 0.00 AND nota <= 5.00),
    CONSTRAINT fk_calificaciones_matricula FOREIGN KEY (id_matricula) REFERENCES matriculas(id_matricula),
    CONSTRAINT fk_calificaciones_asignatura FOREIGN KEY (id_asignatura) REFERENCES asignaturas(id_asignatura)
);

INSERT INTO roles (nombre_rol) VALUES ('Administrador'), ('Docente'), ('Estudiante');