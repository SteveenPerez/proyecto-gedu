# GEDU - Sistema de Gestión Educativa

GEDU es un proyecto web para apoyar la gestión académica de una institución educativa. Organiza usuarios por rol y contempla cursos, asignaturas, matrículas y calificaciones.

El repositorio contiene vistas HTML/CSS/JavaScript, un esquema de base de datos MySQL y controladores PHP. Algunas pantallas funcionan como prototipos independientes: todavía no envían sus datos al backend ni los guardan en la base de datos.

## Funcionalidades

### Registro de estudiantes y docentes

La vista [frontend/formulario.html](frontend/formulario.html) permite seleccionar el tipo de registro y completar los datos personales:

- Para estudiantes, muestra el campo de curso.
- Para docentes, muestra el campo de especialidad.
- Valida los campos obligatorios y el formato del correo.
- Presenta una confirmación visual al enviar el formulario.

La confirmación es local: el formulario aún no crea usuarios en MySQL.

### Asignación de cursos

La vista [frontend/asignacion-cursos.html](frontend/asignacion-cursos.html) permite seleccionar una asignatura y un grado, escribir el nombre del docente y definir el periodo. Al enviar el formulario, agrega una fila a la tabla de la página.

Las asignaciones solo se conservan mientras la página está abierta; todavía no se guardan en la base de datos.

### Inicio de sesión

El controlador [backend/controllers/usuario_controller.php](backend/controllers/usuario_controller.php) contiene la lógica para:

- Buscar usuarios por correo electrónico o número de documento.
- Verificar la contraseña y el estado activo de la cuenta.
- Iniciar una sesión y obtener el rol.
- Devolver una ruta de redirección según el rol.

El controlador no está conectado todavía a una página de inicio de sesión o a rutas HTTP del proyecto.

### Calificaciones

El controlador [backend/controllers/calificacion_controller.php](backend/controllers/calificacion_controller.php) permite registrar o actualizar una nota por matrícula, asignatura y periodo. Valida que el periodo esté entre 1 y 4 y que la nota esté entre 0 y 5; después calcula el promedio de la asignatura.

### Base de datos

El script [database/gedu_schema.sql](database/gedu_schema.sql) crea la base de datos `gedu_db` y las tablas para roles, usuarios, estudiantes, docentes, cursos, asignaturas, matrículas y calificaciones. También define relaciones, restricciones y los roles iniciales de Administrador, Docente y Estudiante.

## Tecnologías

- **HTML5:** estructura de las vistas.
- **CSS3:** presentación adaptable a dispositivos móviles.
- **JavaScript:** interacción y validaciones básicas en las vistas.
- **PHP:** controladores y lógica de autenticación y calificaciones.
- **PDO:** conexión y consultas a la base de datos desde PHP.
- **MySQL:** almacenamiento relacional definido en el esquema SQL.
- **Git y GitHub:** control de versiones y alojamiento del repositorio.

## Estructura del proyecto

```text
proyecto-gedu/
├── backend/
│   ├── config/
│   │   └── conexion.php
│   └── controllers/
│       ├── calificacion_controller.php
│       └── usuario_controller.php
├── database/
│   └── gedu_schema.sql
├── docs/
│   └── diccionario_datos.md
├── frontend/
│   ├── asignacion-cursos.html
│   └── formulario.html
├── .editorconfig
├── ESTANDAR.md
└── README.md
```

## Requisitos

- Un navegador web actualizado para abrir las vistas.
- PHP 7.4 o superior y la extensión PDO MySQL para ejecutar el código del backend.
- Un servidor MySQL para crear y utilizar la base de datos.

## Instalación y ejecución local

### 1. Clonar el repositorio

```bash
git clone https://github.com/SteveenPerez/proyecto-gedu.git
cd proyecto-gedu
```

### 2. Crear la base de datos

Ejecuta `database/gedu_schema.sql` desde MySQL Workbench o desde una terminal con el cliente de MySQL:

```bash
mysql -u root -p < database/gedu_schema.sql
```

El script crea `gedu_db` y las tablas necesarias. Revisa [docs/diccionario_datos.md](docs/diccionario_datos.md) para conocer las columnas y relaciones.

### 3. Configurar la conexión

Edita [backend/config/conexion.php](backend/config/conexion.php) y configura el host, el nombre de la base de datos, el usuario y la contraseña de tu instalación local. No guardes contraseñas reales en el repositorio.

### 4. Abrir las vistas

Desde la carpeta raíz, inicia el servidor integrado de PHP:

```bash
php -S 127.0.0.1:8000
```

Abre estas direcciones en el navegador:

- Registro: <http://127.0.0.1:8000/frontend/formulario.html>
- Asignación de cursos: <http://127.0.0.1:8000/frontend/asignacion-cursos.html>

Las vistas también pueden abrirse directamente en el navegador. El servidor de PHP permite servirlas desde una dirección local, pero no conecta por sí mismo los formularios con los controladores.

## Estado y alcance actual

Las vistas de registro y asignación son prototipos de frontend y no persisten información. Los controladores PHP y el esquema de base de datos están presentes, pero aún hace falta integrarlos mediante rutas o endpoints y conectar las vistas con esas operaciones para tener un flujo completo de registro, inicio de sesión, asignación y calificación.

## Equipo 2

- **Steveen Pérez Polania** (Líder) — [@SteveenPerez](https://github.com/SteveenPerez)
- **Integrante 2** — [@usuario-github-2](https://github.com/jefferson-bot)
- **Integrante 3** — [@usuario-github-3](https://github.com/tovarcorreamaicolstibeninem-dotcom)
