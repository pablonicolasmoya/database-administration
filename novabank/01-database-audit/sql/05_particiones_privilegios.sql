-- NovaBank | 05 — Particiones y privilegios

-- 26 | PARTITIONS: inventario de tamaño y filas estimadas por partición.
SELECT TABLE_NAME AS NombreTabla,
       PARTITION_NAME AS NombreParticion,
       SUBPARTITION_NAME AS NombreSubparticion,
       PARTITION_METHOD AS MetodoParticion,
       TABLE_ROWS AS RegistrosEstimados,
       DATA_LENGTH AS EspacioDatos,
       INDEX_LENGTH AS EspacioIndices
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = DATABASE()
  AND PARTITION_NAME IS NOT NULL
ORDER BY NombreTabla ASC, PARTITION_ORDINAL_POSITION ASC,
         SUBPARTITION_ORDINAL_POSITION ASC;

-- 27 | PARTITIONS: resumen de almacenamiento en tablas particionadas.
SELECT TABLE_NAME AS NombreTabla,
       PARTITION_METHOD AS MetodoParticion,
       COUNT(DISTINCT PARTITION_NAME) AS CantidadParticiones,
       SUM(TABLE_ROWS) AS TotalRegistrosEstimados,
       SUM(DATA_LENGTH) AS TotalEspacioDatos,
       SUM(INDEX_LENGTH) AS TotalEspacioIndices,
       ROUND(SUM(DATA_LENGTH + INDEX_LENGTH) / 1048576, 2) AS EspacioTotalMiB
FROM INFORMATION_SCHEMA.PARTITIONS
WHERE TABLE_SCHEMA = DATABASE()
  AND PARTITION_NAME IS NOT NULL
GROUP BY TABLE_NAME, PARTITION_METHOD
ORDER BY EspacioTotalMiB DESC, NombreTabla ASC;

-- 28 | USER_PRIVILEGES: privilegios globales visibles y otorgamiento.
-- Es información de servidor: no se filtra con DATABASE().
SELECT GRANTEE AS NombreUsuario,
       PRIVILEGE_TYPE AS TipoPrivilegio,
       IS_GRANTABLE AS PuedeOtorgar
FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE',
                         'CREATE', 'DROP', 'ALTER', 'INDEX')
ORDER BY NombreUsuario ASC, TipoPrivilegio ASC;

-- 29 | USER_PRIVILEGES: resumen de cuentas con varios permisos globales.
-- Criterio didáctico: cuatro tipos no implican por sí solos riesgo.
-- No se exige que IS_GRANTABLE tenga dos valores en una misma cuenta.
SELECT GRANTEE AS NombreUsuario,
       COUNT(*) AS CantidadPrivilegios,
       COUNT(DISTINCT PRIVILEGE_TYPE) AS CantidadTiposPrivilegios,
       COUNT(DISTINCT IS_GRANTABLE) AS CantidadTiposOtorgamiento
FROM INFORMATION_SCHEMA.USER_PRIVILEGES
WHERE PRIVILEGE_TYPE IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE',
                         'CREATE', 'DROP', 'ALTER', 'INDEX')
GROUP BY GRANTEE
HAVING CantidadTiposPrivilegios >= 4
ORDER BY CantidadTiposPrivilegios DESC, NombreUsuario ASC
LIMIT 5;
