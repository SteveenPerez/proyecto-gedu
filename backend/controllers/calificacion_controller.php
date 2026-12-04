<?php

require_once __DIR__ . '/../config/conexion.php';

class CalificacionController
{
    private PDO $db;

    public function __construct()
    {
        $conexion = new Conexion();
        $this->db = $conexion->obtenerConexion();
    }

    public function registrarNota(int $idMatricula, int $idAsignatura, int $periodo, float $nota): array
    {
        if ($periodo < 1 || $periodo > 4) {
            return ['exito' => false, 'mensaje' => 'El periodo académico debe estar entre 1 y 4.'];
        }

        if ($nota < 0.0 || $nota > 5.0) {
            return ['exito' => false, 'mensaje' => 'La nota debe estar entre 0.0 y 5.0.'];
        }

        $sql = "INSERT INTO calificaciones (id_matricula, id_asignatura, periodo, nota)
                VALUES (:id_matricula, :id_asignatura, :periodo, :nota)
                ON DUPLICATE KEY UPDATE nota = VALUES(nota)";

        $stmt = $this->db->prepare($sql);
        $stmt->execute([
            ':id_matricula' => $idMatricula,
            ':id_asignatura' => $idAsignatura,
            ':periodo' => $periodo,
            ':nota' => round($nota, 2)
        ]);

        $promedio = $this->calcularPromedioAsignatura($idMatricula, $idAsignatura);

        return [
            'exito' => true,
            'mensaje' => 'Calificación registrada correctamente.',
            'promedio_acumulado' => $promedio
        ];
    }

    public function calcularPromedioAsignatura(int $idMatricula, int $idAsignatura): float
    {
        $sql = "SELECT AVG(nota) AS promedio
                FROM calificaciones
                WHERE id_matricula = :id_matricula AND id_asignatura = :id_asignatura";

        $stmt = $this->db->prepare($sql);
        $stmt->execute([
            ':id_matricula' => $idMatricula,
            ':id_asignatura' => $idAsignatura
        ]);
        $resultado = $stmt->fetch();

        return $resultado && $resultado['promedio'] !== null
            ? round((float) $resultado['promedio'], 2)
            : 0.0;
    }
}