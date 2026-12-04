# Diccionario de Datos - Proyecto GEDU

Base de datos relacional `gedu_db` con codificación `utf8mb4_unicode_ci`.

## 1. Tabla `roles`
Almacena los perfiles de acceso del sistema.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_rol` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único del rol. |
| `nombre_rol` | `VARCHAR(30)` | `NOT NULL, UNIQUE` | Nombre del rol (`Administrador`, `Docente`, `Estudiante`). |

## 2. Tabla `usuarios`
Credenciales y datos personales base de todos los actores.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_usuario` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único del usuario. |
| `id_rol` | `INT` | `NOT NULL, FOREIGN KEY -> roles(id_rol)` | Rol asignado al usuario. |
| `documento` | `VARCHAR(20)` | `NOT NULL, UNIQUE` | Número de identificación. |
| `nombres` | `VARCHAR(80)` | `NOT NULL` | Nombres completos. |
| `apellidos` | `VARCHAR(80)` | `NOT NULL` | Apellidos completos. |
| `correo` | `VARCHAR(120)` | `NOT NULL, UNIQUE` | Correo electrónico institucional. |
| `contrasena_hash` | `VARCHAR(255)` | `NOT NULL` | Hash seguro generado con `password_hash()`. |
| `estado` | `TINYINT(1)` | `NOT NULL, DEFAULT 1` | `1` activo, `0` inactivo. |
| `fecha_registro` | `TIMESTAMP` | `DEFAULT CURRENT_TIMESTAMP` | Fecha y hora de creación. |

## 3. Tabla `estudiantes`
Extensión de datos académicos para usuarios con rol estudiante.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_estudiante` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único del estudiante. |
| `id_usuario` | `INT` | `NOT NULL, UNIQUE, FOREIGN KEY -> usuarios(id_usuario)` | Vínculo uno a uno con `usuarios`. |
| `codigo_estudiante` | `VARCHAR(20)` | `NOT NULL, UNIQUE` | Código interno de matrícula. |
| `acudiente` | `VARCHAR(120)` | `NOT NULL` | Nombre completo del acudiente responsable. |

## 4. Tabla `docentes`
Extensión de datos profesionales para usuarios con rol docente.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_docente` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único del docente. |
| `id_usuario` | `INT` | `NOT NULL, UNIQUE, FOREIGN KEY -> usuarios(id_usuario)` | Vínculo uno a uno con `usuarios`. |
| `especialidad` | `VARCHAR(100)` | `NOT NULL` | Área de conocimiento principal. |

## 5. Tabla `cursos`
Grados o grupos académicos habilitados por año lectivo.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_curso` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único del curso. |
| `nombre_curso` | `VARCHAR(50)` | `NOT NULL, UNIQUE(nombre_curso, anio_lectivo)` | Denominación del grupo (ej. `10-A`). |
| `anio_lectivo` | `YEAR` | `NOT NULL` | Año académico correspondiente. |

## 6. Tabla `asignaturas`
Materias dictadas en cada curso por un docente asignado.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_asignatura` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único de la asignatura. |
| `id_curso` | `INT` | `NOT NULL, FOREIGN KEY -> cursos(id_curso)` | Curso al que pertenece la materia. |
| `id_docente` | `INT` | `NOT NULL, FOREIGN KEY -> docentes(id_docente)` | Docente titular de la asignatura. |
| `nombre_asignatura` | `VARCHAR(80)` | `NOT NULL` | Nombre de la materia. |

## 7. Tabla `matriculas`
Vinculación formal de un estudiante a un curso.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_matricula` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único de la matrícula. |
| `id_estudiante` | `INT` | `NOT NULL, FOREIGN KEY -> estudiantes(id_estudiante)` | Estudiante matriculado. |
| `id_curso` | `INT` | `NOT NULL, FOREIGN KEY -> cursos(id_curso)` | Curso asignado. |
| `fecha_matricula` | `DATE` | `NOT NULL` | Fecha de formalización. |
| `estado_matricula` | `ENUM('Activa','Retirada')` | `NOT NULL, DEFAULT 'Activa'` | Estado actual de la inscripción. |

## 8. Tabla `calificaciones`
Notas parciales por periodo académico y asignatura.

| Columna | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_calificacion` | `INT` | `PRIMARY KEY, AUTO_INCREMENT` | Identificador único de la calificación. |
| `id_matricula` | `INT` | `NOT NULL, FOREIGN KEY -> matriculas(id_matricula)` | Matrícula del estudiante evaluado. |
| `id_asignatura` | `INT` | `NOT NULL, FOREIGN KEY -> asignaturas(id_asignatura)` | Asignatura evaluada. |
| `periodo` | `TINYINT` | `NOT NULL` | Periodo académico (`1` a `4`). |
| `nota` | `DECIMAL(3,2)` | `NOT NULL, CHECK (0.00 <= nota <= 5.00)` | Calificación numérica en escala de 0.00 a 5.00. |
| `fecha_registro` | `TIMESTAMP` | `DEFAULT CURRENT_TIMESTAMP` | Marca temporal de registro o actualización. |