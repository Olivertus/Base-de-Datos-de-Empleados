# Base de Datos de Empleados (3FN)

Diseño de una base de datos en MySQL para gestionar empleados y departamentos, normalizada hasta Tercera Forma Normal.

## Archivos del repositorio

| Archivo | Descripción |
|---|---|
| `empleados_db.mwb` | Modelo relacional original de MySQL Workbench |
| `empleados_db.png` | Diagrama relacional exportado a imagen |
| `empleados_db.sql` | Script para crear la base de datos y las tablas |

## Entidades y atributos

**Departamentos**
- `ID_Departamento` (PK, autoincremental)
- `Nombre_Departamento` (único, obligatorio)

**Empleados**
- `ID_Empleado` (PK, autoincremental)
- `Nombre_Empleado`
- `Cargo`
- `Salario` (DECIMAL, no negativo)
- `ID_Departamento` (FK → Departamentos)

## Relación

Un departamento tiene muchos empleados (1:N). Cada empleado pertenece a un solo departamento.

## Justificación de la normalización

- **1FN:** todos los atributos son atómicos, sin grupos repetitivos; cada tabla tiene clave primaria.
- **2FN:** todas las claves primarias son simples (un solo campo), por lo que no hay dependencias parciales.
- **3FN:** el nombre del departamento depende de `ID_Departamento`, no del empleado, así que vive en su propia tabla. En `Empleados` ningún atributo no clave depende de otro atributo no clave. Así se evita repetir el nombre del departamento en cada empleado.

## Ejecución

1. Abrir MySQL Workbench y conectarse al servidor.
2. Abrir `empleados_db.sql` (File → Open SQL Script).
3. Ejecutar todo el script (rayo).
4. Verificar con el `SELECT` final.

## Diagrama

![Diagrama relacional](empleados_db.png)

## Evidencia

![Resultado del JOIN](evidencia_join.png)
