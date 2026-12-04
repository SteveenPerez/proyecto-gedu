# Estándar de Codificación - Proyecto GEDU

## 1. Estrategia de Ramas
- `main`: código estable en producción (protegida, solo recibe cambios mediante Pull Request aprobado).
- `develop`: rama de integración del equipo.
- `feature/<modulo-tarea>`: nuevas funcionalidades (ej. `feature/login-usuarios`).
- `fix/<descripcion>`: corrección de errores.
- `docs/<descripcion>`: documentación.
- `chore/<descripcion>`: configuración y mantenimiento.

## 2. Commits Convencionales
Formato obligatorio: `<tipo>: <descripción corta en minúsculas e imperativo>`
- `feat`: nueva funcionalidad
- `fix`: corrección de error
- `docs`: cambios en documentación
- `style`: formato y estilos sin alterar lógica
- `refactor`: mejora interna de código
- `chore`: tareas de configuración
- `ci`: integración continua

## 3. Convenciones de Código (PHP / JS / SQL / HTML)
- **Archivos y carpetas:** `kebab-case` o `snake_case` en minúsculas sin espacios ni tildes (ej. `gestion_usuarios.php`).
- **Clases:** `PascalCase` (ej. `UsuarioController`).
- **Funciones y variables:** `camelCase` (ej. `registrarMatricula()`).
- **Tablas y columnas SQL:** `snake_case` en minúsculas (ej. `estudiantes`, `fecha_registro`).
- **Regla de revisión:** Ningún integrante aprueba su propio Pull Request.