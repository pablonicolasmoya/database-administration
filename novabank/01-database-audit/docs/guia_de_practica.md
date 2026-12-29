# Guía de práctica DBA

Estas consultas provienen de los temas trabajados durante la formación. Se adaptaron para que funcionen sobre el esquema activo y para conservar únicamente ejercicios útiles en un portfolio. Los números identifican las consultas en los archivos SQL.

## 01 — Inventario y capacidad

| Nº | Área | Consigna de práctica |
|---:|---|---|
| 01 | SCHEMATA | Identificar el nombre, el juego de caracteres y la intercalación de la base activa. |
| 02 | TABLES | Inventariar las tablas físicas con motor, registros estimados y tamaño. |
| 03 | TABLES | Calcular el almacenamiento total de las tablas InnoDB. |
| 04 | TABLES | Identificar las cinco tablas InnoDB de mayor tamaño y calcular el porcentaje ocupado por índices. |
| 05 | ENGINES | Consultar los motores soportados y sus capacidades de transacciones, puntos de guardado y XA. |

## 02 — Estructura e índices

| Nº | Área | Consigna de práctica |
|---:|---|---|
| 06 | COLUMNS | Elaborar un diccionario técnico de columnas de la base actual. |
| 07 | COLUMNS | Identificar columnas que no admiten NULL y tienen un valor predeterminado no nulo. |
| 08 | COLUMNS | Identificar tablas con más de cuatro columnas y más de dos tipos de datos diferentes. |
| 09 | STATISTICS | Listar índices BTREE no únicos y sus partes en orden. |
| 10 | STATISTICS | Contar índices diferentes y partes de índice por tabla. |
| 11 | STATISTICS | Detectar índices compuestos de dos o más partes. |

## 03 — Integridad referencial

| Nº | Área | Consigna de práctica |
|---:|---|---|
| 12 | TABLE_CONSTRAINTS | Enumerar restricciones por tabla y por tipo. |
| 13 | TABLE_CONSTRAINTS | Identificar tablas con al menos dos claves foráneas. |
| 14 | KEY_COLUMN_USAGE | Identificar las columnas de las claves primarias. |
| 15 | KEY_COLUMN_USAGE | Construir el mapa de referencias entre columnas. |
| 16 | KEY_COLUMN_USAGE | Identificar tablas que tienen al menos dos claves foráneas hacia dos tablas distintas. |
| 17 | REFERENTIAL_CONSTRAINTS | Revisar las reglas de actualización y eliminación de cada relación. |
| 18 | REFERENTIAL_CONSTRAINTS | Localizar tablas referenciadas por dos o más tablas distintas del esquema activo. |
| 19 | CHECK_CONSTRAINTS | Enumerar condiciones de validación definidas. |
| 20 | CHECK_CONSTRAINTS | Buscar condiciones que mencionen los campos AmountCents u OpeningBalanceCents. |

## 04 — Objetos y automatización

| Nº | Área | Consigna de práctica |
|---:|---|---|
| 21 | VIEWS | Inventariar las vistas, su actualizabilidad y contexto de seguridad. |
| 22 | ROUTINES | Contar rutinas, tipos de rutinas, accesos y contextos de seguridad por definidor. |
| 23 | TRIGGERS | Listar triggers, eventos, momentos y orden de ejecución. |
| 24 | TRIGGERS | Detectar tablas que tienen dos o más triggers. |
| 25 | EVENTS | Identificar tareas recurrentes, su estado, intervalo y última ejecución. |

## 05 — Particiones y privilegios

| Nº | Área | Consigna de práctica |
|---:|---|---|
| 26 | PARTITIONS | Listar particiones y subparticiones con su tamaño y filas estimadas. |
| 27 | PARTITIONS | Resumir el almacenamiento de tablas particionadas. |
| 28 | USER_PRIVILEGES | Inventariar privilegios globales visibles y su capacidad de otorgamiento. |
| 29 | USER_PRIVILEGES | Resumir cuentas con al menos cuatro de los tipos de privilegios seleccionados. |

## Recordatorios de sintaxis

```sql
SELECT columna, COUNT(*) AS total
FROM esquema.tabla
WHERE condicion
GROUP BY columna
HAVING COUNT(*) >= 2
ORDER BY total DESC
LIMIT 5;
```

- WHERE filtra filas; HAVING filtra grupos. En MySQL, HAVING y ORDER BY pueden utilizar alias de SELECT.
- COUNT(*) cuenta filas; COUNT(columna) omite NULL; COUNT(DISTINCT columna) cuenta valores distintos no nulos.
- SUM suma valores, no filas. Para contar índices compuestos se cuentan partes, no cada fila como un índice distinto.
- DATABASE() es una función; no debe ir entre comillas.
- TABLE_SCHEMA suele indicar el esquema de una tabla. ROUTINE_SCHEMA, TRIGGER_SCHEMA, EVENT_SCHEMA y CONSTRAINT_SCHEMA se usan en las tablas de metadatos correspondientes.
- CONSTRAINT_NAME identifica una restricción por nombre; CONSTRAINT_TYPE identifica el tipo. En KEY_COLUMN_USAGE, las claves foráneas se distinguen por una referencia no nula.
- IS_NULLABLE contiene YES o NO. COLUMN_DEFAULT describe el valor predeterminado; no confundir NULL con el texto 'NULL'.
- AND combina condiciones simultáneas. IN acepta alternativas. Para OR junto con AND, utilizar paréntesis.
- LIKE 'test%' busca prefijos; LIKE '%backup' busca sufijos; LIKE '%temp%' busca coincidencias internas.
- Una consulta vacía puede ser un resultado correcto. Primero revisar la existencia de objetos y la visibilidad del usuario.

## Ajustes respecto de los ejercicios originales

Se eliminaron filtros arbitrarios que podían ocultar todo el inventario en una base pequeña. Se corrigió el cálculo de espacio total para sumar datos e índices antes de convertir a MiB; se conservó una protección contra división por cero. Se distinguió entre cantidad de índices y cantidad de partes indexadas, entre columnas no nulas y valores predeterminados, y entre nombres y tipos de restricciones.

En el ejercicio de privilegios se retiró el requisito de dos tipos de otorgamiento distintos porque no constituye un criterio fiable para detectar permisos peligrosos. Las consultas no clasifican cuentas ni motores como seguros o inseguros automáticamente.
