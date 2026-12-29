# NovaBank — Database Metadata Audit

**Pablo Nicolás Moya | MySQL · Database Administration**

Proyecto de práctica sobre NovaBank, un banco ficticio. El objetivo es construir un inventario técnico de una base de datos y detectar aspectos que requieren revisión mediante consultas de solo lectura a `INFORMATION_SCHEMA`.

> Proyecto de aprendizaje, no auditoría de un banco real. Las consultas fueron seleccionadas y corregidas con asistencia de IA a partir de mis ejercicios de formación. Los resultados dependen de la instancia de MySQL y deben verificarse antes de publicarlos como evidencia.

## Qué demuestra este proyecto

- Exploración de bases, tablas y columnas; lectura de metadatos.
- Inventario de almacenamiento, motores e índices.
- Análisis de claves primarias, foráneas y restricciones de validación.
- Identificación de vistas, rutinas, triggers, eventos y particiones.
- Revisión inicial de privilegios globales visibles.
- Filtrado, agrupación, agregaciones, alias y ordenamiento aplicados a tareas DBA.

## Alcance

15 áreas de INFORMATION_SCHEMA, organizadas en cinco bloques de auditoría. Solo consultas de lectura: no se crean ni eliminan tablas, usuarios, índices ni registros. Esta primera etapa no incluye JOIN, EXPLAIN, optimización, backups, restauración, replicación ni monitoreo operativo avanzado.

## Estructura

```text
novabank-dba-audit/
├── README.md
├── .gitignore
├── sql/
│   ├── 01_inventario_capacidad.sql
│   ├── 02_columnas_indices.sql
│   ├── 03_integridad_referencial.sql
│   ├── 04_objetos_automatizacion.sql
│   └── 05_particiones_privilegios.sql
└── docs/
    ├── guia_de_practica.md
    └── evidencia.md
```

## Cómo ejecutar

1. Abrir MySQL Workbench y conectarse a un servidor de práctica MySQL 8.x.
2. Importar la base ficticia NovaBank que ya se utilizó en el curso. La base original no está incluida en este repositorio: los scripts son independientes de sus datos de negocio.
3. Seleccionar el esquema correspondiente:
   ```sql
   USE novabank;
   SELECT DATABASE();
   ```
4. Abrir los archivos de la carpeta `sql/` en orden y ejecutar una consulta por vez. En Workbench, se puede seleccionar el bloque y usar el botón de ejecución.
5. Registrar resultados reales en [docs/evidencia.md](docs/evidencia.md). No incluir credenciales, identificadores de cuentas reales ni información sensible.

**OneCompiler:** si el entorno asigna `sandbox_db`, cargar primero el script NovaBank Lite y comprobar `SELECT DATABASE();`. No ejecutar `USE novabank` si no está permitido. Las consultas utilizan `DATABASE()` para adaptarse al esquema activo.

## Interpretación

- El recuento de filas de InnoDB y la cardinalidad de índices son estimaciones, no conteos exactos.
- Datos e índices se informan en bytes y, cuando corresponde, en MiB (1 MiB = 1.048.576 bytes).
- Los inventarios pueden devolver cero filas si no existen objetos (vistas, rutinas, eventos, etc.), si no cumplen los filtros o si no son visibles para el usuario.
- Los privilegios globales visibles no equivalen a una auditoría completa de permisos efectivos; no se cubren roles, permisos por esquema o tabla ni privilegios dinámicos.
- Los umbrales de los ejercicios son criterios didácticos, no políticas reales de un banco.

Los scripts se revisaron estáticamente; quedan pendientes su ejecución en MySQL y la captura de evidencia verificable.

## Próximos pasos

- Completar las evidencias de ejecución y documentar los hallazgos.
- Relacionar metadatos de distintas tablas mediante JOIN.
- Incorporar análisis de rendimiento, seguridad y recuperación progresivamente.

## English summary

Read-only MySQL metadata audit exercises for a fictional bank. Covers schema inventory, storage, columns, indexes, constraints, referential integrity, database objects, partitions and visible global privileges. This is a learning portfolio, not a production audit. Execution evidence is pending.
