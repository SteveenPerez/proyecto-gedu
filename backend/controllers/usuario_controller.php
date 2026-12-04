<?php

require_once __DIR__ . '/../config/conexion.php';

class UsuarioController
{
    private PDO $db;

    public function __construct()
    {
        $conexion = new Conexion();
        $this->db = $conexion->obtenerConexion();
    }

    public function iniciarSesion(string $identificador, string $contrasena): array
    {
        $identificadorLimpio = trim($identificador);

        if ($identificadorLimpio === '' || $contrasena === '') {
            return ['exito' => false, 'mensaje' => 'Todos los campos son obligatorios.'];
        }

        $sql = "SELECT u.id_usuario, u.nombres, u.apellidos, u.contrasena_hash, u.estado, r.nombre_rol
                FROM usuarios u
                INNER JOIN roles r ON u.id_rol = r.id_rol
                WHERE u.correo = :correo OR u.documento = :documento
                LIMIT 1";

        $stmt = $this->db->prepare($sql);
        $stmt->execute([
            ':correo' => $identificadorLimpio,
            ':documento' => $identificadorLimpio
        ]);
        $usuario = $stmt->fetch();

        if (!$usuario || !password_verify($contrasena, $usuario['contrasena_hash'])) {
            return ['exito' => false, 'mensaje' => 'Credenciales inválidas.'];
        }

        if ((int) $usuario['estado'] !== 1) {
            return ['exito' => false, 'mensaje' => 'Usuario inactivo. Contacte al administrador.'];
        }

        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
        session_regenerate_id(true);

        $_SESSION['id_usuario'] = $usuario['id_usuario'];
        $_SESSION['nombre_completo'] = $usuario['nombres'] . ' ' . $usuario['apellidos'];
        $_SESSION['rol'] = $usuario['nombre_rol'];

        $rutasPorRol = [
            'Administrador' => '/frontend/panel_admin.html',
            'Docente' => '/frontend/panel_docente.html',
            'Estudiante' => '/frontend/panel_estudiante.html'
        ];

        return [
            'exito' => true,
            'rol' => $usuario['nombre_rol'],
            'redireccion' => $rutasPorRol[$usuario['nombre_rol']] ?? '/frontend/index.html'
        ];
    }
}