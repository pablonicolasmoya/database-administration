-- NovaBank | 02 — Estructura e índices

-- 06 | COLUMNS: diccionario técnico de columnas.
SELECT TABLE_NAME AS NombreTabla,
       COLUMN_NAME AS NombreColumna,
       DATA_TYPE AS TipoDato,
       COLUMN_TYPE AS TipoCompleto,
       IS_NULLABLE AS PermiteNulos,
       COLUMN_DEFAULT AS ValorPredeterminado,
       COLUMN_KEY AS TipoClave,
       ORDINAL_POSITION AS PosicionColumna
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY NombreTabla ASC, PosicionColumna ASC;

-- 07 | COLUMNS: columnas obligatorias con valor predeterminado.
SELECT TABLE_NAME AS NombreTabla,
       COLUMN_NAME AS NombreColumna,
       IS_NULLABLE AS PermiteNulos,
       COLUMN_DEFAULT AS ValorPredeterminado
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND IS_NULLABLE = 'NO'
  AND COLUMN_DEFAULT IS NOT NULL
ORDER BY NombreTabla ASC, NombreColumna ASC;

-- 08 | COLUMNS: tablas con más de cuatro columnas y dos tipos distintos.
SELECT TABLE_NAME AS NombreTabla,
       COUNT(*) AS CantidadColumnas,
       COUNT(DISTINCT DATA_TYPE) AS CantidadTiposDatos
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
GROUP BY TABLE_NAME
HAVING CantidadColumnas > 4
   AND CantidadTiposDatos > 2
ORDER BY CantidadColumnas DESC, NombreTabla ASC;

-- 09 | STATISTICS: inventario de índices no únicos de tipo BTREE.
SELECT TABLE_NAME AS NombreTabla,
       INDEX_NAME AS NombreIndice,
       COLUMN_NAME AS NombreColumna,
       INDEX_TYPE AS TipoIndice,
       NON_UNIQUE AS PermiteDuplicados,
       SEQ_IN_INDEX AS Posicion,
       CARDINALITY AS CardinalidadEstimada
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
  AND NON_UNIQUE = 1
  AND INDEX_TYPE = 'BTREE'
ORDER BY NombreTabla ASC, NombreIndice ASC, Posicion ASC;

-- 10 | STATISTICS: cantidad de índices y partes de índice por tabla.
SELECT TABLE_NAME AS NombreTabla,
       COUNT(DISTINCT INDEX_NAME) AS CantidadIndices,
       COUNT(*) AS CantidadPartesIndice
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
GROUP BY TABLE_NAME
ORDER BY CantidadIndices DESC, NombreTabla ASC;

-- 11 | STATISTICS: índices compuestos de dos o más partes.
SELECT TABLE_NAME AS NombreTabla,
       INDEX_NAME AS NombreIndice,
       COUNT(*) AS CantidadPartes
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
GROUP BY TABLE_NAME, INDEX_NAME
HAVING CantidadPartes >= 2
ORDER BY CantidadPartes DESC, NombreTabla ASC, NombreIndice ASC;
