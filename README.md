# Base de Datos de Empleados (3FN)

Diseño de una base de datos en MySQL para gestionar la información de empleados y departamentos, normalizada hasta la Tercera Forma Normal (3FN) para evitar redundancias y mantener los datos organizados.

## Archivos del repositorio

| Archivo | Descripción |
|---|---|
| `empleados_db.mwb` | Modelo relacional original de MySQL Workbench |
| `empleados_db.png` | Diagrama relacional exportado a imagen |
| `empleados_db.sql` | Script SQL para crear la base de datos y las tablas (incluye datos de prueba y una consulta de verificación) |
| `evidencia_join.png` | Captura de la ejecución del script y del resultado del `JOIN` |

## Entidades y atributos

**Departamentos**

| Campo | Tipo | Restricciones |
|---|---|---|
| `ID_Departamento` | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT |
| `Nombre_Departamento` | VARCHAR(100) | NOT NULL, UNIQUE |

**Empleados**

| Campo | Tipo | Restricciones |
|---|---|---|
| `ID_Empleado` | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT |
| `Nombre_Empleado` | VARCHAR(120) | NOT NULL |
| `Cargo` | VARCHAR(100) | NOT NULL |
| `Salario` | DECIMAL(12,2) | NOT NULL |
| `ID_Departamento` | INT UNSIGNED | FK → `Departamentos.ID_Departamento`, NOT NULL |

## Relación

Un departamento tiene **cero o muchos** empleados (1:N), y cada empleado pertenece a **exactamente un** departamento. Es una relación no identificadora.

La llave foránea `fk_Empleados_Departamentos` usa:
- `ON UPDATE CASCADE`: si cambia el ID de un departamento, se actualiza en sus empleados.
- `ON DELETE RESTRICT`: no permite eliminar un departamento que tenga empleados asociados.

## Diagrama relacional

![Diagrama relacional](empleados_db.png)

## Justificación de la normalización

- **1FN:** todos los atributos son atómicos, no hay grupos repetitivos y cada tabla tiene llave primaria.
- **2FN:** todas las llaves primarias son de un solo campo, por lo que no existen dependencias parciales.
- **3FN:** el nombre del departamento depende de `ID_Departamento` y no del empleado, por eso se almacena en su propia tabla. En `Empleados`, ningún atributo no clave depende de otro atributo no clave (`Cargo` y `Salario` son atributos propios de cada empleado). Así se evita repetir el nombre del departamento en cada fila.

## Cómo ejecutar el script

1. Abrir MySQL Workbench y conectarse a un servidor MySQL.
2. Abrir `empleados_db.sql` (**File → Open SQL Script…**).
3. Ejecutar todo el script (botón del rayo).
4. Refrescar el panel *Schemas* y verificar que existe `empleados_db` con las tablas `Departamentos` y `Empleados`.

El script elimina y vuelve a crear las tablas (`DROP TABLE IF EXISTS`), por lo que puede ejecutarse varias veces sin errores.

## Evidencia

Resultado del `SELECT` con `JOIN` que une cada empleado con su departamento:

![Resultado del JOIN](evidencia_join.png)
