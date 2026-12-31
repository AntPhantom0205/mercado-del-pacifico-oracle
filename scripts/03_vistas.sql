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


create table demo_ventas (
    vendedor varchar2(10),
    sucursal varchar2(10),
    monto    number(6)
);

-- Productos mas vendidos, en general y dentro de su categoria
create or replace view v_ranking_productos as 
with ventas as (
select pr.nombre as producto, 
       ca.nombre as categoria,
       sum(d.cantidad * d.precio_unitario * (1 - d.descuento_pct)) as vendido
    from detalle_pedido d 
    join pedidos p on d.pedido_id = p.pedido_id
    join lotes l on d.lote_id = l.lote_id
    join productos pr on l.producto_id = pr.producto_id
    join categorias ca on pr.categoria_id = ca.categoria_id
    where p.estado <> 'ANULADO'
    group by pr.producto_id, pr.nombre, ca.nombre
)
select producto,
       categoria, 
       vendido,
       rank() over (order by vendido desc) as puesto,
       rank() over (partition by categoria order by vendido desc) as puesto_categoria,
       round(vendido / sum(vendido) over () * 100, 2) as procentaje
from ventas;

--Como van creciendo las ventas, en total y por sucursal
create or replace view v_ventas_acumuladas as
select pedido_id,
       fecha_pedido,
       sucursal,
       total,
       sum(total) over (order by fecha_pedido, pedido_id) as acumulado,
       sum(total) over (partition by sucursal order by fecha_pedido, pedido_id)
       as acumulado_sucursal
from v_ventas;