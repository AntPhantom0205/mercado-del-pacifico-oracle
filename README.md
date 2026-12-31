# Mercado del Pacífico: base de datos en Oracle

Mercado del Pacífico es una pescadería ficticia con sucursales en Puntarenas y Guanacaste. Este proyecto modela su operación en una base de datos Oracle: productos, lotes que llegan de los proveedores, empleados, clientes, pedidos y cambios de precio.

El objetivo es construir el modelo desde cero, documentando cada decisión de diseño: cómo se relacionan las tablas, por qué se normalizan y qué restricciones protegen la integridad de los datos.

Es la primera parte de una serie. Las siguientes partes usarán esta misma base para trabajar el rendimiento y la seguridad.

## Estado

En desarrollo. Ya están las tablas, los datos de prueba y las primeras vistas. Falta la parte de PL/SQL.

## Tecnologías

- Oracle Database
- Oracle SQL Developer
- SQL y PL/SQL

## Estructura

- `scripts/admin/`: scripts que ejecuta el administrador una sola vez (creación de usuarios).
- `scripts/`: creación del esquema y carga de datos de prueba.
- `docs/`: diagrama entidad-relación y decisiones de diseño.

## Cómo ejecutarlo

1. Conectarse como SYSTEM a la base de datos conectable (PDB) y ejecutar `scripts/admin/crear_usuarios.sql`.
2. Conectarse como `mercado_pacifico` y ejecutar `scripts/01_schema.sql` para crear las tablas.
3. Con el mismo usuario, ejecutar `scripts/02_seed.sql` para cargar los datos de prueba.
4. Ejecutar `scripts/03_vistas.sql` para crear las vistas de los reportes.

Para empezar de nuevo, ejecutar `scripts/00_drop.sql` y repetir los pasos 2 y 4.

## Autor

Anthony Obregón, estudiante de Informática Empresarial, Universidad de Costa Rica, Sede del Pacífico.
