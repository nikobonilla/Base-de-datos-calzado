-- =====================================
-- CREAR BASE DE DATOS
-- =====================================

DROP DATABASE IF EXISTS almacen_calzado;
CREATE DATABASE almacen_calzado;
USE almacen_calzado;

-- =====================================
-- 1. PROVEEDOR
-- =====================================

CREATE TABLE proveedor (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nit VARCHAR(20),
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion VARCHAR(150),
    ciudad VARCHAR(100),
    estado VARCHAR(20)
);

-- =====================================
-- 2. CATEGORIA
-- =====================================

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL,
    descripcion VARCHAR(150),
    estado VARCHAR(20)
);

-- =====================================
-- 3. PRODUCTO
-- =====================================

CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    codigo_barras VARCHAR(50),
    nombre VARCHAR(100) NOT NULL,
    marca VARCHAR(100),
    descripcion VARCHAR(150),
    talla INT,
    color VARCHAR(50),
    precio_compra DECIMAL(10,2) NOT NULL,
    precio_venta DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    stock_minimo INT DEFAULT 0,
    estado VARCHAR(20),
    id_categoria INT,
    id_proveedor INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

-- =====================================
-- 4. CLIENTE
-- =====================================

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    tipo_documento VARCHAR(20),
    numero_documento VARCHAR(30),
    nombre VARCHAR(100),
    apellido VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion VARCHAR(150),
    ciudad VARCHAR(100),
    estado VARCHAR(20)
);

-- =====================================
-- 5. PEDIDO_COMPRA
-- =====================================

CREATE TABLE pedido_compra (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    total DECIMAL(10,2),
    estado VARCHAR(30),
    id_proveedor INT,
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);

-- =====================================
-- 6. DETALLE_PEDIDO
-- =====================================

CREATE TABLE detalle_pedido (
    id_detalle_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio_compra DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (id_pedido) REFERENCES pedido_compra(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- =====================================
-- 7. FACTURA (TABLA PRINCIPAL)
-- =====================================

CREATE TABLE factura (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    numero_factura VARCHAR(50),
    fecha DATE,
    metodo_pago ENUM('Efectivo','Tarjeta','Transferencia') NOT NULL,
    subtotal DECIMAL(10,2),
    iva DECIMAL(10,2),
    descuento DECIMAL(10,2),
    total DECIMAL(10,2),
    estado VARCHAR(30),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- =====================================
-- 8. DETALLE_FACTURA
-- =====================================

CREATE TABLE detalle_factura (
    id_detalle_factura INT AUTO_INCREMENT PRIMARY KEY,
    id_factura INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (id_factura) REFERENCES factura(id_factura),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- =====================================
-- 9. MOVIMIENTO_INVENTARIO
-- =====================================

CREATE TABLE movimiento_inventario (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    tipo_movimiento ENUM('ENTRADA','SALIDA','AJUSTE') NOT NULL,
    cantidad INT,
    referencia VARCHAR(50),
    id_producto INT,
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);


-- CONSULTAS --
-- 1 ver todos los clientes --
select * from cliente;
-- 2 listar productos disponibles --
select nombre,talla,precio_compra,stock from producto;
-- 3 buscar un cliente por nombre --
select * from cliente where nombre like '%juan%';
-- 4 mostrar todas las facturas con su cliente --
select f.id_factura,c.nombre,f.fecha,f.total
from factura f
join cliente c on f.id_cliente=c.id_cliente;
-- 5 mostrar el detalle de una factura --
select f.id_factura,c.nombre,p.nombre as producto,df.cantidad,df.subtotal
from factura f
join cliente c on f.id_cliente=c.id_cliente
join detalle_factura df on f.id_factura=df.id_factura
join producto p on df.id_producto=p.id_producto
where f.id_factura = 1;
-- 6 calcular las ventas totales de la tienda --
select sum(total) as total from factura;
-- 7 producto mas vendido --
select p.nombre, sum(df.cantidad) as total
from detalle_factura df
join producto p on df.id_producto=p.id_producto
group by p.nombre
order by total desc
limit 1;
-- 8 clientes con mayor gasto --
select c.nombre,sum(f.total) as total
from cliente c
join factura f on c.id_cliente=f.id_cliente
group by c.nombre
order by total desc;
-- 9 Actualizar stock despues de una venta --
update producto
set stock=stock - 1
where id_producto = 1;
-- 10 qué proveedor vende cada producto y a qué categoría pertenece --
SELECT 
p.nombre AS producto,
p.marca,
c.nombre_categoria AS categoria,
pr.nombre AS proveedor,
p.stock
FROM producto p
JOIN categoria c 
ON p.id_categoria = c.id_categoria
JOIN detalle_pedido dp
ON p.id_producto = dp.id_producto
JOIN pedido_compra pc
ON dp.id_pedido = pc.id_pedido
JOIN proveedor pr
ON pc.id_proveedor = pr.id_proveedor;
-- 11 qué pedidos se hicieron y a qué proveedor --
SELECT 
pc.id_pedido,
pc.fecha,
pr.nombre AS proveedor,
pc.total,
pc.estado
FROM pedido_compra pc
JOIN proveedor pr
ON pc.id_proveedor = pr.id_proveedor;
-- 12 detalle de los pedidos, productos comprados --
SELECT 
pc.id_pedido,
pc.fecha,
p.nombre AS producto,
dp.cantidad,
dp.precio_compra,
dp.subtotal
FROM detalle_pedido dp
JOIN pedido_compra pc
ON dp.id_pedido = pc.id_pedido
JOIN producto p
ON dp.id_producto = p.id_producto;
-- 13
SELECT 
mi.fecha,
mi.tipo_movimiento,
p.nombre AS producto,
c.nombre_categoria AS categoria,
mi.cantidad,
mi.referencia
FROM movimiento_inventario mi
JOIN producto p 
ON mi.id_producto = p.id_producto
JOIN categoria c 
ON p.id_categoria = c.id_categoria;

DROP DATABASE IF EXISTS almacen_calzado;