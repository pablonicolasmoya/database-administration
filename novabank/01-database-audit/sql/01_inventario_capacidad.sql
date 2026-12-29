-- NovaBank | 01 — Inventario y capacidad
-- Ejecutar con el esquema de práctica seleccionado.
SELECT DATABASE() AS BaseActual, VERSION() AS VersionMySQL;

-- 01 | SCHEMATA: identificar el esquema activo, charset y collation.
SELECT SCHEMA_NAME AS NombreBaseDatos,
       DEFAULT_CHARACTER_SET_NAME AS JuegoCaracteres,
       DEFAULT_COLLATION_NAME AS Intercalacion
FROM INFORMATION_SCHEMA.SCHEMATA
WHERE SCHEMA_NAME = DATABASE();

-- 02 | TABLES: inventariar tablas físicas y espacio estimado.
SELECT TABLE_NAME AS NombreTabla,
       TABLE_TYPE AS TipoTabla,
       ENGINE AS Motor,
       TABLE_ROWS AS RegistrosEstimados,
       DATA_LENGTH AS EspacioDatos,
       INDEX_LENGTH AS EspacioIndices,
       DATA_LENGTH + INDEX_LENGTH AS EspacioTotal
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY EspacioTotal DESC, NombreTabla ASC;

-- 03 | TABLES: resumir la capacidad de las tablas InnoDB.
SELECT TABLE_SCHEMA AS NombreBaseDatos,
       COUNT(*) AS CantidadTablas,
       SUM(TABLE_ROWS) AS TotalRegistrosEstimados,
       SUM(DATA_LENGTH) AS TotalEspacioDatos,
       SUM(INDEX_LENGTH) AS TotalEspacioIndices,
       SUM(DATA_LENGTH + INDEX_LENGTH) AS EspacioTotal,
       ROUND(SUM(DATA_LENGTH + INDEX_LENGTH) / 1048576, 2) AS EspacioTotalMiB,
       MAX(DATA_LENGTH) AS MayorEspacioDatos,
       AVG(DATA_LENGTH) AS PromedioEspacioDatos
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND ENGINE = 'InnoDB'
GROUP BY TABLE_SCHEMA;

-- 04 | TABLES: cinco tablas más grandes y proporción de índices.
SELECT TABLE_NAME AS NombreTabla,
       ENGINE AS Motor,
       TABLE_ROWS AS RegistrosEstimados,
       DATA_LENGTH AS EspacioDatos,
       INDEX_LENGTH AS EspacioIndices,
       DATA_LENGTH + INDEX_LENGTH AS EspacioTotal,
       ROUND((DATA_LENGTH + INDEX_LENGTH) / 1048576, 2) AS EspacioTotalMiB,
       ROUND(100.0 * INDEX_LENGTH /
             NULLIF(DATA_LENGTH + INDEX_LENGTH, 0), 2) AS PorcentajeIndices
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND ENGINE = 'InnoDB'
  AND DATA_LENGTH + INDEX_LENGTH > 0
ORDER BY EspacioTotal DESC, NombreTabla ASC
LIMIT 5;

-- 05 | ENGINES: motores disponibles en el servidor y capacidades.
SELECT ENGINE AS NombreMotor,
       SUPPORT AS EstadoSoporte,
       TRANSACTIONS AS SoporteTransacciones,
       SAVEPOINTS AS SoportePuntosGuardado,
       XA AS SoporteTransaccionesXA
FROM INFORMATION_SCHEMA.ENGINES
WHERE SUPPORT IN ('YES', 'DEFAULT')
ORDER BY NombreMotor ASC;
