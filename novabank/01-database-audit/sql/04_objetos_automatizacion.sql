-- NovaBank | 04 — Objetos y automatización

-- 21 | VIEWS: inventario de vistas, actualización y contexto de seguridad.
SELECT TABLE_NAME AS NombreVista,
       DEFINER AS UsuarioDefinidor,
       SECURITY_TYPE AS TipoSeguridad,
       IS_UPDATABLE AS EsActualizable,
       CHECK_OPTION AS OpcionValidacion
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY NombreVista ASC;

-- 22 | ROUTINES: resumen de procedimientos y funciones por definidor.
SELECT DEFINER AS UsuarioDefinidor,
       COUNT(*) AS CantidadRutinas,
       COUNT(DISTINCT ROUTINE_TYPE) AS CantidadTiposRutinas,
       COUNT(DISTINCT SQL_DATA_ACCESS) AS CantidadTiposAcceso,
       COUNT(DISTINCT SECURITY_TYPE) AS CantidadTiposSeguridad
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = DATABASE()
  AND ROUTINE_NAME NOT LIKE 'test%'
  AND ROUTINE_NAME NOT LIKE '%backup'
GROUP BY DEFINER
ORDER BY CantidadRutinas DESC, UsuarioDefinidor ASC;

-- 23 | TRIGGERS: inventariar eventos, momento y orden de ejecución.
SELECT EVENT_OBJECT_TABLE AS NombreTabla,
       TRIGGER_NAME AS NombreTrigger,
       EVENT_MANIPULATION AS TipoEvento,
       ACTION_TIMING AS MomentoEjecucion,
       ACTION_ORDER AS OrdenEjecucion,
       DEFINER AS UsuarioDefinidor
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = DATABASE()
ORDER BY NombreTabla ASC, TipoEvento ASC, MomentoEjecucion ASC,
         OrdenEjecucion ASC, NombreTrigger ASC;

-- 24 | TRIGGERS: tablas con más de un trigger.
SELECT EVENT_OBJECT_TABLE AS NombreTabla,
       COUNT(*) AS CantidadTriggers,
       COUNT(DISTINCT EVENT_MANIPULATION) AS CantidadTiposEventos,
       COUNT(DISTINCT ACTION_TIMING) AS CantidadTiposMomentos,
       COUNT(DISTINCT DEFINER) AS CantidadUsuarios
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = DATABASE()
GROUP BY EVENT_OBJECT_TABLE
HAVING CantidadTriggers >= 2
ORDER BY CantidadTriggers DESC, NombreTabla ASC;

-- 25 | EVENTS: inventario de tareas recurrentes y su última ejecución.
SELECT EVENT_NAME AS NombreEvento,
       STATUS AS EstadoEvento,
       INTERVAL_VALUE AS ValorIntervalo,
       INTERVAL_FIELD AS UnidadIntervalo,
       TIME_ZONE AS ZonaHoraria,
       LAST_EXECUTED AS UltimaEjecucion,
       DEFINER AS UsuarioDefinidor
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA = DATABASE()
  AND EVENT_TYPE = 'RECURRING'
ORDER BY UltimaEjecucion DESC, NombreEvento ASC;
