--00_drop.sql
--Borra todas las tablas y datos para empezar de nuevo.
--ejecutar conectado como mercado_pacifico.
--el orden importa: primero las tablas hijas y al final los catalogos.

--Borrar las tablas
drop table historial_productos purge;
drop table detalle_pedido purge;
drop table lotes purge;
drop table pedidos purge;
drop table clientes purge;
drop table empleados purge;
drop table niveles_salariales purge;
drop table productos purge;
drop table categorias purge;
drop table sucursales purge;
drop table proveedores purge;
drop table regiones purge;

--Borrado de secuencia
drop sequence seq_pedidos;

--Eliminar vista
drop view v_ventas;
drop view v_inventario;
--Con funcion Rank() Over()
drop view v_ventas_acumuladas;
drop view v_ranking_productos;