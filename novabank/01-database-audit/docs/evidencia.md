# Evidencia de ejecución — completar antes de publicar

Estado inicial: **pendiente de ejecutar en una instancia MySQL y documentar**.

No utilizar resultados inventados. Guardar capturas propias con información ficticia y ocultar nombres de usuarios, hosts o definidores reales. Un resultado de cero filas también puede registrarse si se verificó el contexto.

## Entorno

- Fecha:
- Versión de MySQL:
- Herramienta: Workbench / OneCompiler / otra
- Esquema activo:
- Base de práctica: NovaBank / NovaBank Lite
- Permisos disponibles (descripción general, sin credenciales):

## Consultas recomendadas para documentar primero

| Consulta | Evidencia a obtener | Estado |
|---|---|---|
| 02 | Inventario de tablas | Pendiente |
| 03 | Resumen de almacenamiento | Pendiente |
| 04 | Cinco tablas de mayor tamaño | Pendiente |
| 06 | Diccionario de columnas | Pendiente |
| 10–11 | Índices por tabla y compuestos | Pendiente |
| 14–15 | Claves primarias y relaciones | Pendiente |
| 17–18 | Reglas y dependencias referenciales | Pendiente |
| 19 | Restricciones CHECK | Pendiente |
| 21–25 | Objetos y automatización, incluso si no existen | Pendiente |
| 26–27 | Particiones, incluso si no existen | Pendiente |
| 28–29 | Privilegios visibles (anonimizar) | Pendiente |

## Hallazgos

Completar para cada consulta prioritaria:

- **Número y objetivo:**
- **Resultado observado:**
- **Interpretación técnica:**
- **Limitación o recomendación:**

Ejemplo de formato (sin resultados simulados): «Consulta 04 — Se identificaron [cantidad] tablas. La tabla [nombre] tiene [valor] MiB asignados. Revisar los datos de tamaño antes de tomar decisiones; el conteo de filas de InnoDB es estimado».

## Antes de subir a GitHub

- [ ] Ejecuté las consultas y anoté las que retornaron filas, las vacías y los errores.
- [ ] Puedo explicar las cinco consultas principales sin leer la solución.
- [ ] Reemplacé los campos pendientes por evidencia propia o los dejé explícitamente pendientes.
- [ ] No incluí datos reales, credenciales, backups ni capturas sensibles.
- [ ] Identifiqué la base ficticia y la ayuda recibida en el README.
