# Modelo de datos

## Diagrama

```mermaid
erDiagram
    REGIONES ||--o{ SUCURSALES : tiene
    REGIONES |o--o{ PROVEEDORES : ubica
    SUCURSALES ||--o{ EMPLEADOS : emplea
    EMPLEADOS |o--o{ EMPLEADOS : supervisa
    SUCURSALES ||--o{ LOTES : almacena
    CATEGORIAS ||--o{ PRODUCTOS : agrupa
    PRODUCTOS ||--o{ LOTES : "se recibe en"
    PROVEEDORES ||--o{ LOTES : entrega
    PRODUCTOS ||--o{ HISTORIAL_PRECIOS : "cambia de precio"
    LOTES ||--o{ DETALLE_PEDIDO : "se vende en"
    PEDIDOS ||--|{ DETALLE_PEDIDO : contiene
    CLIENTES ||--o{ PEDIDOS : hace
    EMPLEADOS ||--o{ PEDIDOS : atiende
    SUCURSALES ||--o{ PEDIDOS : registra
    NIVELES_SALARIALES {
        char nivel PK
        number salario_min
        number salario_max
    }
```

## Decisiones de diseño

**Cada lote queda en una sucursal.** Un lote llega a un solo lugar, así que `lotes` tiene `sucursal_id` y es obligatorio. Si en el futuro se hicieran traslados entre sucursales, habría que cambiar esto por una tabla intermedia.

**El inventario se guarda en el lote.** `lotes` tiene `cantidad_disponible`, que baja con cada venta y sube si se anula un pedido. Se podría calcular cada vez sumando las ventas, pero con muchos pedidos sería lento. A cambio, hay que mantener el dato al día, y eso lo hace un trigger.

**Un proveedor puede no tener región.** Los importadores traen producto de fuera del país, por eso `proveedores.region_id` acepta nulos.

**Un pedido debe tener al menos una línea.** Esto no se puede obligar con una llave foránea, porque la llave está en `detalle_pedido`. Se va a controlar en el paquete de pedidos.

**Hay dos relaciones de muchos a muchos.** Un producto tiene muchos proveedores y un proveedor entrega muchos productos: la tabla `lotes` las une. Un pedido tiene muchos lotes y un lote se vende en muchos pedidos: la tabla `detalle_pedido` las une.

**`niveles_salariales` no tiene llave foránea.** El nivel de un empleado se busca por rango de salario (`BETWEEN`), no por un código guardado en `empleados`.

## Normalización

Las tablas están en tercera forma normal: cada dato se guarda en un solo lugar. Por ejemplo, el teléfono del proveedor está en `proveedores` y no se repite en cada lote.

Hay cuatro casos que parecen datos repetidos, pero se dejaron así por una razón:

**`pedidos.sucursal_id`.** El empleado ya tiene una sucursal, pero esa es donde trabaja hoy. La del pedido es donde se hizo la venta. Si un empleado se traslada, sus ventas anteriores no deben cambiar de sucursal.

**`detalle_pedido.precio_unitario`.** Es el precio del producto el día de la venta. Si el precio sube después, los pedidos viejos quedan igual.

**`lotes.cantidad_disponible`.** Se podría calcular restando las ventas, pero se guarda para consultar el inventario más rápido.

**`productos.precio_venta`.** El precio actual también está en `historial_precios`. Se deja en `productos` porque es lo que más se consulta. El precio solo se cambia en `productos`, y un trigger va a actualizar el historial.