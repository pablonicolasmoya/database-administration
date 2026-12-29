-- NovaBank | 03 — Integridad y restricciones

-- 12 | TABLE_CONSTRAINTS: inventario de restricciones.
SELECT TABLE_NAME AS NombreTabla,
       CONSTRAINT_NAME AS NombreRestriccion,
       CONSTRAINT_TYPE AS TipoRestriccion
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY NombreTabla ASC, TipoRestriccion ASC, NombreRestriccion ASC;

-- 13 | TABLE_CONSTRAINTS: tablas con dos o más claves foráneas.
SELECT TABLE_NAME AS NombreTabla,
       COUNT(*) AS CantidadClavesForaneas
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
  AND CONSTRAINT_TYPE = 'FOREIGN KEY'
GROUP BY TABLE_NAME
HAVING CantidadClavesForaneas >= 2
ORDER BY CantidadClavesForaneas DESC, NombreTabla ASC;

-- 14 | KEY_COLUMN_USAGE: columnas de claves primarias.
SELECT TABLE_NAME AS NombreTabla,
       COLUMN_NAME AS NombreColumna,
       CONSTRAINT_NAME AS NombreRestriccion,
       ORDINAL_POSITION AS PosicionColumna
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND CONSTRAINT_NAME = 'PRIMARY'
ORDER BY NombreTabla ASC, PosicionColumna ASC;

-- 15 | KEY_COLUMN_USAGE: mapa de columnas y referencias de claves foráneas.
SELECT TABLE_NAME AS TablaOrigen,
       COLUMN_NAME AS ColumnaOrigen,
       CONSTRAINT_NAME AS NombreRestriccion,
       REFERENCED_TABLE_SCHEMA AS BaseReferenciada,
       REFERENCED_TABLE_NAME AS TablaReferenciada,
       REFERENCED_COLUMN_NAME AS ColumnaReferenciada
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TablaOrigen ASC, NombreRestriccion ASC, ORDINAL_POSITION ASC;

-- 16 | KEY_COLUMN_USAGE: tablas con dos o más FK a dos tablas distintas.
SELECT TABLE_NAME AS NombreTabla,
       COUNT(DISTINCT CONSTRAINT_NAME) AS CantidadClavesForaneas,
       COUNT(DISTINCT REFERENCED_TABLE_SCHEMA, REFERENCED_TABLE_NAME)
           AS CantidadTablasReferenciadas
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
GROUP BY TABLE_NAME
HAVING CantidadClavesForaneas >= 2
   AND CantidadTablasReferenciadas >= 2
ORDER BY CantidadClavesForaneas DESC, NombreTabla ASC;

-- 17 | REFERENTIAL_CONSTRAINTS: reglas de actualización y borrado.
SELECT TABLE_NAME AS NombreTabla,
       CONSTRAINT_NAME AS NombreRestriccion,
       UNIQUE_CONSTRAINT_SCHEMA AS BaseReferenciada,
       REFERENCED_TABLE_NAME AS TablaReferenciada,
       UPDATE_RULE AS ReglaActualizacion,
       DELETE_RULE AS ReglaEliminacion
FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE()
ORDER BY NombreTabla ASC, NombreRestriccion ASC;

-- 18 | REFERENTIAL_CONSTRAINTS: tablas referenciadas con varias dependencias.
SELECT UNIQUE_CONSTRAINT_SCHEMA AS BaseReferenciada,
       REFERENCED_TABLE_NAME AS TablaReferenciada,
       COUNT(DISTINCT TABLE_NAME) AS CantidadTablasDependientes,
       COUNT(*) AS CantidadClavesForaneas
FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE()
GROUP BY UNIQUE_CONSTRAINT_SCHEMA, REFERENCED_TABLE_NAME
HAVING CantidadTablasDependientes >= 2
ORDER BY CantidadTablasDependientes DESC, TablaReferenciada ASC;

-- 19 | CHECK_CONSTRAINTS: inventariar expresiones de validación.
SELECT CONSTRAINT_SCHEMA AS NombreBaseDatos,
       CONSTRAINT_NAME AS NombreRestriccion,
       CHECK_CLAUSE AS CondicionValidacion
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE()
ORDER BY NombreRestriccion ASC;

-- 20 | CHECK_CONSTRAINTS: localizar validaciones de importes.
-- La coincidencia textual no garantiza que el importe esté bien validado.
SELECT CONSTRAINT_NAME AS NombreRestriccion,
       CHECK_CLAUSE AS CondicionValidacion
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE()
  AND (CHECK_CLAUSE LIKE '%AmountCents%'
       OR CHECK_CLAUSE LIKE '%OpeningBalanceCents%')
ORDER BY NombreRestriccion ASC;
