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

create table proveedores (
    proveedor_id number (5),
    nombre varchar2 (80) not null,
    tipo varchar2 (12) not null,
    telefono varchar2 (15),
    region_id number (3), 
    
    constraint proveedores_pk primary key (proveedor_id),
    constraint proveedores_tipo_ck check (tipo in 
    ('PESCADOR', 'COOPERATIVA', 'IMPORTADOR')),
    
    -- proveedores - regiones
    constraint proveedores_region_fk
    foreign key (region_id)
    references regiones (region_id)
);

create table clientes(
    cliente_id number(6), 
    nombre varchar2(80) not null,
    tipo varchar2(12) not null,
    email varchar2(80),
    telefono varchar(15),
    fecha_registro date default sysdate not null,
    limite_credito number(10,2),
    
    constraint clientes_pk primary key (cliente_id), 
    constraint cliente_email_uk unique (email),
    constraint cliente_tipo_ck check (tipo in ('RESTAURANTE', 'HOTEL', 'PARTICULAR')),
    constraint cliente_limite_ck check (limite_credito >= 0)
);

--Cantidad es lo que llego. Cantidad_disponible es lo que queda por vender
create table lotes(
    lote_id number(8),
    producto_id number(5) not null,
    proveedor_id number(5) not null,
    sucursal_id number(4) not null,
    fecha_captura date not null,
    fecha_ingreso timestamp default systimestamp not null,
    fecha_vencimiento date not null,
    cantidad number(8,2) not null,
    cantidad_disponible number(8,2) not null,
    costo_unitario number(10,2) not null,
    
    constraint lotes_pk primary key (lote_id),
    constraint lotes_fechas_ck check (fecha_vencimiento > fecha_captura),
    constraint lotes_cantidad_ck check (cantidad > 0),
    constraint lotes_disponible_ck check (cantidad_disponible between 0 and cantidad),
    constraint lotes_costo_ck check (costo_unitario > 0),
    
    -- lotes- producto
    constraint lotes_producto_fk
    foreign key (producto_id)
    references productos(producto_id),
    
    -- lotes-proveedor
    constraint lotes_proveedor_fk
    foreign key (proveedor_id)
    references proveedores(proveedor_id),
    
    -- lotes-sucursal
    constraint lotes_sucursal_fk
    foreign key (sucursal_id)
    references sucursales(sucursal_id)
);

create table pedidos(
    pedido_id number(8),
    cliente_id number(6) not null, 
    empleado_id number(6) not null,
    sucursal_id number (4) not null,
    fecha_pedido timestamp with time zone default systimestamp not null,
    estado varchar2(10) default 'PENDIENTE' not null,
    
    constraint pedidos_pk primary key (pedido_id),
    constraint pedidos_estado_ck check 
    (estado in ('PENDIENTE', 'PAGADO', 'ENTREGADO', 'ANULADO')),
    
    --Pedido - Cliente
    constraint pedidos_cliente_fk
    foreign key (cliente_id)
    references clientes(cliente_id),
    --Pedido - Empleado
    constraint pedidos_empleado_fk 
    foreign key (empleado_id)
    references empleados(empleado_id),
    --Pedido - Sucursal
    constraint pedidos_sucursal_fk
    foreign key (sucursal_id)
    references sucursales(sucursal_id)
);
--Si se borra un pedido, se borra sus lineas
create table detalle_pedido(
    pedido_id number(8),
    linea number(3),
    lote_id number(8) not null,
    cantidad number(8,2) not null,
    precio_unitario number(10,2) not null,
    descuento_pct number (3,2) default 0 not null,
    
    constraint detalle_pk primary key (pedido_id, linea),
    constraint detalle_cantidad_ck check (cantidad > 0),
    constraint detalle_precio_ck check (precio_unitario > 0),
    constraint detalle_descuento_ck check (descuento_pct between 0 and 0.50),
    
    constraint detalle_pedido_fk
    foreign key (pedido_id)
    references pedidos (pedido_id)
    on delete cascade,
    
    constraint detalle_lote_fk
    foreign key (lote_id)
    references lotes (lote_id)
);

-- La table de fecha_fin vacia significa que es el precio actual
create table historial_precios (
    producto_id number(5),
    fecha_inicio date, 
    fecha_fin date,
    precio number (10,2) not null,
    
    constraint historial_pk primary key (producto_id, fecha_inicio),
    constraint historial_precio_ck check (precio > 0),
    constraint historial_fechas_ck check (fecha_fin > fecha_inicio),
    
    -- historialprecio - producto
    constraint historial_producto_fk
    foreign key (producto_id)
    references productos (producto_id)
);

--Crear secuencia para pedidos
create sequence seq_pedidos
start with 1000 increment by 1 nocache;