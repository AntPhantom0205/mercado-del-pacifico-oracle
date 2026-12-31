-- 03_vistas.sql
--Consultas guardadas para los reportes
--Ejecutar conectado como mercado_pacifico

--Total de cada pedido, sin contar los anulados
create or replace view v_ventas as 
select p.pedido_id,
       p.fecha_pedido,
       s.nombre as sucursal, 
       c.nombre as cliente,
       sum(d.cantidad * d.precio_unitario * (1 - d.descuento_pct)) as total
from pedidos p
join clientes c on p.cliente_id = c.cliente_id
join sucursales s on p.sucursal_id = s.sucursal_id 
join detalle_pedido d on p.pedido_id = d.pedido_id
where p.estado <> 'ANULADO' 
group by p.pedido_id, p.fecha_pedido, s.nombre, c.nombre;

--Prueba
select sucursal, sum(total) as vendido
from v_ventas 
group by sucursal;

--Cuanto porcentaje de producto queda en cada lote
create or replace view v_inventario as
select l.lote_id,
       p.nombre as producto,
       s.nombre as sucursal,
       l.cantidad,
       l.cantidad_disponible,
       round(l.cantidad_disponible/l.cantidad * 100, 2) as porcentaje
from lotes l
join sucursales s on l.sucursal_id = s.sucursal_id
join productos p on l.producto_id = p.producto_id;