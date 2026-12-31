--02_seed.sql
--datos de prueba. todos son ficticios.
--ejecutar conectado como mercado_pacifico, despyes de 01_schema.sql.

--Regiones
insert into regiones (region_id, nombre) values (1, 'Puntarenas');
insert into regiones (region_id, nombre) values (2, 'Guanacaste');
insert into regiones (region_id, nombre) values (3, 'San Jose');
insert into regiones (region_id, nombre) values (4, 'Limon');

--Categorias
insert into categorias (categoria_id, nombre) values (1, 'Pescado');
insert into categorias (categoria_id, nombre) values (2, 'Marisco');
insert into categorias (categoria_id, nombre) values (3, 'Molusco');
insert into categorias (categoria_id, nombre) values (4, 'Procesado');

--Niveles_salariales
insert into niveles_salariales (nivel, salario_min, salario_max) values ('A', 300000, 499999.99);
insert into niveles_salariales (nivel, salario_min, salario_max) values ('B', 500000, 799999.99);
insert into niveles_salariales (nivel, salario_min, salario_max) values ('C', 800000, 1199999.99);
insert into niveles_salariales (nivel, salario_min, salario_max) values ('D', 1200000, 2500000);

--Sucursales
insert into sucursales (sucursal_id, nombre, region_id, fecha_apertura) values (10, 'Mercado Central Puntarenas', 1, date '2015-03-01');
insert into sucursales (sucursal_id, nombre, region_id, fecha_apertura) values (20, 'Sucursal El Roble', 1, date '2019-08-15');
insert into sucursales (sucursal_id, nombre, region_id, fecha_apertura) values (30, 'Sucursal Liberia', 2, date '2022-02-01');

--Empleados
-- primero los jefes, porque jefe_id apunta a esta misma tabla
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (100, 'Laura', 'Mora', 'laura.mora@mercadopacifico.example', 'GERENTE', 1500000, null, date '2015-03-01', null, 10);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (101, 'Carlos', 'Jimenez', 'carlos.jimenez@mercadopacifico.example', 'ADMINISTRADOR', 950000, null, date '2016-05-10', 100, 10);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (102, 'Ana', 'Rojas', 'ana.rojas@mercadopacifico.example', 'VENDEDOR', 450000, 0.05, date '2020-01-15', 101, 10);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (103, 'Jose', 'Vargas', 'jose.vargas@mercadopacifico.example', 'VENDEDOR', 470000, 0.08, date '2021-06-01', 101, 10);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (104, 'Maria', 'Solis', 'maria.solis@mercadopacifico.example', 'ADMINISTRADOR', 900000, null, date '2019-08-15', 100, 20);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (105, 'Diego', 'Castro', 'diego.castro@mercadopacifico.example', 'VENDEDOR', 430000, 0.05, date '2022-03-20', 104, 20);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (106, 'Sofia', 'Araya', 'sofia.araya@mercadopacifico.example', 'BODEGUERO', 380000, null, date '2023-07-03', 104, 20);
insert into empleados (empleado_id, nombre, apellido, email, puesto, salario, comision_pct, fecha_ingreso, jefe_id, sucursal_id)
values (107, 'Luis', 'Herrera', 'luis.herrera@mercadopacifico.example', 'VENDEDOR', 440000, null, date '2024-02-12', 100, 30);

--Productos
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (1, 'Pargo rojo', 1, 'KG', 6500, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (2, 'Corvina reina', 1, 'KG', 5800, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (3, 'Dorado', 1, 'KG', 4200, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (4, 'Atun aleta amarilla', 1, 'KG', 7900, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (5, 'Camaron jumbo', 2, 'KG', 12500, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (6, 'Langosta', 2, 'KG', 18000, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (7, 'Calamar', 3, 'KG', 4800, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (8, 'Pulpo', 3, 'KG', 7200, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (9, 'Piangua', 3, 'UND', 350, 'S');
insert into productos (producto_id, nombre, categoria_id, unidad, precio_venta, activo) values (10, 'Filete de tilapia', 4, 'KG', 3900, 'N');

--Proveedores
insert into proveedores (proveedor_id, nombre, tipo, telefono, region_id) values (1, 'Cooperativa Pescadores del Estero', 'COOPERATIVA', '2661-1111', 1);
insert into proveedores (proveedor_id, nombre, tipo, telefono, region_id) values (2, 'Juan Quesada', 'PESCADOR', '8888-1234', 1);
insert into proveedores (proveedor_id, nombre, tipo, telefono, region_id) values (3, 'Mariscos del Golfo', 'COOPERATIVA', null, 1);
insert into proveedores (proveedor_id, nombre, tipo, telefono, region_id) values (4, 'Importadora Pacifico Sur', 'IMPORTADOR', '2222-4567', null);
insert into proveedores (proveedor_id, nombre, tipo, telefono, region_id) values (5, 'Pedro Alvarado', 'PESCADOR', null, 2);

insert into clientes (cliente_id, nombre, tipo, email, telefono, fecha_registro, limite_credito)
values (1, 'Restaurante La Marea', 'RESTAURANTE', 'compras@lamarea.example', null, date '2023-01-10', 2000000);
insert into clientes (cliente_id, nombre, tipo, email, telefono, fecha_registro, limite_credito)
values (2, 'Hotel Brisas del Golfo', 'HOTEL', 'proveeduria@brisas.example', '2661-2222', date '2022-06-05', 5000000);
insert into clientes (cliente_id, nombre, tipo, email, telefono, fecha_registro, limite_credito)
values (3, 'Andrea Campos', 'PARTICULAR', null, '8701-5555', date '2025-09-14', null);
insert into clientes (cliente_id, nombre, tipo, email, telefono, fecha_registro, limite_credito)
values (4, 'Soda El Muelle', 'RESTAURANTE', 'elmuelle@correo.example', null, date '2024-11-02', 800000);
insert into clientes (cliente_id, nombre, tipo, email, telefono, fecha_registro, limite_credito)
values (5, 'Roberto Nunez', 'PARTICULAR', 'rnunez@correo.example', null, date '2026-01-20', null);

--Lotes
-- cantidad_disponible ya tiene restadas las ventas de mas abajo
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1001, 1, 2, 10, date '2026-11-20', timestamp '2026-11-20 14:30:00', date '2026-11-25', 45.5, 35.5, 4200);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1002, 2, 1, 10, date '2026-11-21', timestamp '2026-11-21 09:15:00', date '2026-11-26', 60, 52, 3700);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1003, 5, 3, 10, date '2026-11-22', timestamp '2026-11-22 16:00:00', date '2026-11-27', 25, 20, 8900);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1004, 4, 4, 10, date '2026-11-18', timestamp '2026-11-23 08:00:00', date '2026-12-03', 80, 65, 5600);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1005, 7, 1, 20, date '2026-11-25', timestamp '2026-11-25 10:45:00', date '2026-11-30', 30, 24, 3000);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1006, 9, 5, 20, date '2026-11-26', timestamp '2026-11-26 07:30:00', date '2026-11-29', 500, 476, 180);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1007, 3, 2, 20, date '2026-11-28', timestamp '2026-11-28 13:20:00', date '2026-12-03', 40, 36, 2500);
insert into lotes (lote_id, producto_id, proveedor_id, sucursal_id, fecha_captura, fecha_ingreso, fecha_vencimiento, cantidad, cantidad_disponible, costo_unitario)
values (1008, 6, 3, 10, date '2026-11-29', timestamp '2026-11-29 15:10:00', date '2026-12-02', 12, 12, 13000);

--Pedidos
-- nextval crea el numero del pedido y currval lo repite en sus lineas
insert into pedidos (pedido_id, cliente_id, empleado_id, sucursal_id, fecha_pedido, estado)
values (seq_pedidos.nextval, 1, 102, 10, timestamp '2026-11-21 10:00:00 -06:00', 'ENTREGADO');
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 1, 1001, 10, 6500, 0);
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 2, 1002, 8, 5800, 0.05);

insert into pedidos (pedido_id, cliente_id, empleado_id, sucursal_id, fecha_pedido, estado)
values (seq_pedidos.nextval, 2, 103, 10, timestamp '2026-11-23 15:30:00 -06:00', 'PAGADO');
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 1, 1003, 5, 12500, 0.10);
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 2, 1004, 15, 7900, 0.10);

insert into pedidos (pedido_id, cliente_id, empleado_id, sucursal_id, fecha_pedido, estado)
values (seq_pedidos.nextval, 3, 105, 20, timestamp '2026-11-26 09:00:00 -06:00', 'ENTREGADO');
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 1, 1006, 24, 350, 0);

insert into pedidos (pedido_id, cliente_id, empleado_id, sucursal_id, fecha_pedido, estado)
values (seq_pedidos.nextval, 4, 105, 20, timestamp '2026-11-28 17:45:00 -06:00', 'PENDIENTE');
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 1, 1005, 6, 4800, 0);
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 2, 1007, 4, 4200, 0);

-- pedido anulado: no descuenta inventario
insert into pedidos (pedido_id, cliente_id, empleado_id, sucursal_id, fecha_pedido, estado)
values (seq_pedidos.nextval, 2, 102, 10, timestamp '2026-11-29 16:20:00 -06:00', 'ANULADO');
insert into detalle_pedido (pedido_id, linea, lote_id, cantidad, precio_unitario, descuento_pct) values (seq_pedidos.currval, 1, 1008, 3, 18000, 0);

--Historial_precios
-- cada producto tiene su precio actual, con fecha_fin vacia
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (1, date '2026-01-01', date '2026-06-30', 6000);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (1, date '2026-07-01', null, 6500);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (2, date '2026-01-01', null, 5800);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (3, date '2026-01-01', null, 4200);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (4, date '2026-03-01', null, 7900);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (5, date '2026-01-01', date '2026-09-30', 11800);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (5, date '2026-10-01', null, 12500);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (6, date '2026-01-01', null, 18000);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (7, date '2026-01-01', null, 4800);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (8, date '2026-01-01', null, 7200);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (9, date '2026-01-01', null, 350);
insert into historial_precios (producto_id, fecha_inicio, fecha_fin, precio) values (10, date '2026-01-01', null, 3900);

--Guardar los datos
commit;
