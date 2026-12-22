-- 01_schema.sql
-- Crea las tablas de mercado del pacifico.
--Ejecutar conectado como mercado_pacifico.

create table regiones (
    region_id number(3),
    nombre varchar2(40) not null,
    
    constraint regiones_pk primary key (region_id),
    constraint regiones_nombre_uk unique(nombre)
);

create table categorias(
    categoria_id number (3),
    nombre varchar2(40) not null,
    
    constraint categorias_pk primary key (categoria_id),
    constraint categoria_nombre_uk unique (nombre)
);

--No tiene llave foranea: esto porque el nivel se busca por rango de salario
create table niveles_salariales(
    nivel char(1),
    salario_min number (10,2) not null,
    salario_max number (10,2) not null,
    
    constraint niveles_pk primary key (nivel),
    constraint niveles_rango_ck check (salario_min < salario_max)
);

create table sucursales(
    sucursal_id number (4),
    nombre varchar2(60) not null,
    region_id number(3) not null,
    fecha_apertura date not null,
    
    constraint sucursales_pk primary key (sucursal_id),
    
    --Sucursal - region
    constraint sucursales_region_fk
    foreign key (region_id)
    references regiones (region_id)
);

--jefe_id apunta a la misma tabla. es opcional porque la gerente no tiene jefe
create table empleados(
    empleado_id number(6),
    nombre varchar2(40) not null,
    apellido varchar2(40) not null,
    email varchar2(80) not null,
    puesto varchar2(20) not null,
    salario number(10,2) not null,
    comision_pct number(3,2),
    fecha_ingreso date default sysdate not null,
    jefe_id number (6),
    sucursal_id number(4) not null,
    
    constraint empleados_pk primary key (empleado_id),
    constraint empleados_email_uk unique (email),
    constraint empleados_salario_ck check (salario > 0),
    constraint empleados_comision_ck check (comision_pct between 0 and 0.30),
    
    -- empleado - jefe
    constraint empleados_jefe_fk
    foreign key (jefe_id)
    references empleados (empleado_id),
    
    -- empleado - sucursal
    constraint empleados_sucursal_fk
    foreign key (sucursal_id)
    references sucursales (sucursal_id)
);

create table productos(
    producto_id number(5),
    nombre varchar2(60) not null,
    categoria_id number (3) not null,
    unidad varchar2(3) default 'KG' not null,
    precio_venta number(10,2) not null,
    activo char(1) default 'S' not null,
    
    constraint productos_pk primary key (producto_id),
    constraint productos_unidad_ck check (unidad in ('KG', 'UND')),
    constraint productos_precio_ck check (precio_venta > 0),
    constraint productos_activo_ck check (activo in ('S', 'N')),
    
    --Productos - Categoria
    constraint productos_categoria_fk
    foreign key (categoria_id)
    references categorias (categoria_id)

);

