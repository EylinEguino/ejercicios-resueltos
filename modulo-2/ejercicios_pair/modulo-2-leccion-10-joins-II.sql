
1. --- Listar los productos que no han sido vendidos.
SELECT productos.nombre_producto
FROM productos
LEFT JOIN ventas ON productos.id_producto = ventas.id_producto
WHERE ventas.id_producto IS NULL;
-- El LEFT JOIN conecta productos con ventas, pero si no hay ventas asociadas, los valores de la tabla ventas serán NULL.
-- El filtro WHERE ventas.id_producto IS NULL devuelve solo los productos que no tienen ventas registradas.

2. -- Identificar productos que están en un almacén pero no en otro, y viceversa.
SELECT 
    a.id_producto, 
    a.cantidad AS cantidad_almacen_a, 
    NULL AS cantidad_almacen_b
FROM almacen_a a
LEFT JOIN almacen_b b ON a.id_producto = b.id_producto
WHERE b.id_producto IS NULL  -- Solo los productos que están en almacen_a pero no en almacen_b

UNION

SELECT 
    b.id_producto, 
    NULL AS cantidad_almacen_a, 
    b.cantidad AS cantidad_almacen_b
FROM almacen_b b
LEFT JOIN almacen_a a ON b.id_producto = a.id_producto
WHERE a.id_producto IS NULL;  -- Solo los productos que están en almacen_b pero no en almacen_a


3. -- Generar un ranking de vendedores basado en el total de ventas en un período específico.
SELECT 
    vendedores.nombre AS vendedor,
    SUM(ventas.cantidad * ventas.precio_unitario) AS total_ventas,
    RANK() OVER (ORDER BY SUM(ventas.cantidad * ventas.precio_unitario) DESC) AS ranking
FROM vendedores
LEFT JOIN ventas ON vendedores.id_vendedor = ventas.id_vendedor
WHERE ventas.fecha_venta BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY vendedores.nombre
ORDER BY ranking;


4. --  Encuentra Clientes con Pedidos en 2024 pero no en 2023
SELECT DISTINCT c.nombre AS cliente
FROM usuarios c
LEFT JOIN pedidos p_2024 ON c.id_usuario = p_2024.id_usuario AND YEAR(p_2024.fecha_pedido) = 2024
LEFT JOIN pedidos p_2023 ON c.id_usuario = p_2023.id_usuario AND YEAR(p_2023.fecha_pedido) = 2023
WHERE p_2024.id_pedido IS NOT NULL AND p_2023.id_pedido IS NULL;

-- Usamos dos LEFT JOIN para conectar los clientes con sus pedidos en 2024 (p_2024) y en 2023 (p_2023), aplicando filtros en la cláusula ON para cada año.
-- El filtro p_2024.id_pedido IS NOT NULL asegura que el cliente tenga pedidos en 2024.
-- El filtro p_2023.id_pedido IS NULL excluye a los clientes con pedidos en 2023.