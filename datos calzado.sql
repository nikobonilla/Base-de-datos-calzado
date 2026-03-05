USE almacen_calzado;

INSERT INTO categoria (nombre_categoria, descripcion, estado) VALUES
('Deportivos','Calzado deportivo','Activo'),
('Casuales','Uso diario','Activo'),
('Formales','Eventos y oficina','Activo'),
('Sandalias','Calzado abierto','Activo'),
('Botas','Botas largas','Activo'),
('Infantil','Calzado para niños','Activo'),
('Running','Especial para correr','Activo'),
('Urbano','Moda urbana','Activo'),
('Trabajo','Calzado industrial','Activo'),
('Fiesta','Eventos especiales','Activo');

INSERT INTO proveedor (nombre,nit,telefono,email,direccion,ciudad,estado) VALUES
('Nike Colombia','900111001','3001111111','nike@mail.com','Calle 1','Bogota','Activo'),
('Adidas SAS','900111002','3002222222','adidas@mail.com','Calle 2','Medellin','Activo'),
('Puma Ltda','900111003','3003333333','puma@mail.com','Calle 3','Cali','Activo'),
('Reebok SAS','900111004','3004444444','reebok@mail.com','Calle 4','Bogota','Activo'),
('Crocs SA','900111005','3005555555','crocs@mail.com','Calle 5','Barranquilla','Activo'),
('Bosi','900111006','3006666666','bosi@mail.com','Calle 6','Bogota','Activo'),
('Velez','900111007','3007777777','velez@mail.com','Calle 7','Medellin','Activo'),
('Calzado ABC','900111008','3008888888','abc@mail.com','Calle 8','Cali','Activo'),
('Calzado XYZ','900111009','3009999999','xyz@mail.com','Calle 9','Bogota','Activo'),
('Import Shoes','900111010','3010000000','import@mail.com','Calle 10','Cartagena','Activo');

INSERT INTO cliente (tipo_documento,numero_documento,nombre,apellido,telefono,email,direccion,ciudad,estado) VALUES
('CC','1001','Juan','Perez','3101111111','juan@mail.com','Cra 1','Bogota','Activo'),
('CC','1002','Maria','Gomez','3102222222','maria@mail.com','Cra 2','Bogota','Activo'),
('CC','1003','Carlos','Lopez','3103333333','carlos@mail.com','Cra 3','Medellin','Activo'),
('CC','1004','Ana','Martinez','3104444444','ana@mail.com','Cra 4','Cali','Activo'),
('CC','1005','Pedro','Ramirez','3105555555','pedro@mail.com','Cra 5','Bogota','Activo'),
('CC','1006','Laura','Torres','3106666666','laura@mail.com','Cra 6','Cali','Activo'),
('CC','1007','Luis','Castro','3107777777','luis@mail.com','Cra 7','Medellin','Activo'),
('CC','1008','Sofia','Morales','3108888888','sofia@mail.com','Cra 8','Bogota','Activo'),
('CC','1009','Miguel','Rojas','3109999999','miguel@mail.com','Cra 9','Barranquilla','Activo'),
('CC','1010','Valentina','Diaz','3110000000','valen@mail.com','Cra 10','Cartagena','Activo');

INSERT INTO producto (codigo_barras,nombre,marca,descripcion,talla,color,precio_compra,precio_venta,stock,stock_minimo,estado,id_categoria,id_proveedor) VALUES
('001','Air Max','Nike','Deportivo',38,'Negro',200000,280000,20,5,'Activo',1,1),
('002','Superstar','Adidas','Casual',39,'Blanco',180000,250000,15,5,'Activo',2,2),
('003','Classic','Reebok','Deportivo',40,'Azul',150000,220000,10,5,'Activo',1,4),
('004','Runner Pro','Puma','Running',41,'Rojo',170000,240000,12,5,'Activo',7,3),
('005','Elegance','Bosi','Formal',42,'Cafe',210000,300000,8,3,'Activo',3,6),
('006','Kids Fun','ABC','Infantil',30,'Rosado',90000,130000,18,5,'Activo',6,8),
('007','Urban Style','XYZ','Urbano',40,'Gris',160000,230000,14,5,'Activo',8,9),
('008','Safety Pro','Import','Trabajo',41,'Negro',190000,270000,9,3,'Activo',9,10),
('009','Beach','Crocs','Sandalia',38,'Azul',80000,120000,25,5,'Activo',4,5),
('010','Fiesta Gold','Velez','Fiesta',39,'Dorado',220000,320000,7,2,'Activo',10,7);

INSERT INTO pedido_compra (fecha,total,estado,id_proveedor) VALUES
('2024-01-01',2000000,'Recibido',1),
('2024-01-02',1800000,'Recibido',2),
('2024-01-03',1500000,'Recibido',3),
('2024-01-04',2200000,'Recibido',4),
('2024-01-05',2100000,'Recibido',5),
('2024-01-06',1900000,'Recibido',6),
('2024-01-07',1700000,'Recibido',7),
('2024-01-08',1600000,'Recibido',8),
('2024-01-09',1400000,'Recibido',9),
('2024-01-10',1300000,'Recibido',10);

INSERT INTO detalle_pedido (id_pedido,id_producto,cantidad,precio_compra,subtotal) VALUES
(1,1,10,200000,2000000),
(2,2,8,180000,1440000),
(3,3,7,150000,1050000),
(4,4,9,170000,1530000),
(5,5,6,210000,1260000),
(6,6,12,90000,1080000),
(7,7,10,160000,1600000),
(8,8,5,190000,950000),
(9,9,15,80000,1200000),
(10,10,4,220000,880000);

INSERT INTO factura (numero_factura,fecha,metodo_pago,subtotal,iva,descuento,total,estado,id_cliente) VALUES
('F001','2024-02-01','Efectivo',280000,53200,0,333200,'Pagada',1),
('F002','2024-02-02','Tarjeta',250000,47500,0,297500,'Pagada',2),
('F003','2024-02-03','Transferencia',220000,41800,0,261800,'Pagada',3),
('F004','2024-02-04','Efectivo',240000,45600,0,285600,'Pagada',4),
('F005','2024-02-05','Tarjeta',300000,57000,0,357000,'Pagada',5),
('F006','2024-02-06','Transferencia',130000,24700,0,154700,'Pagada',6),
('F007','2024-02-07','Efectivo',230000,43700,0,273700,'Pagada',7),
('F008','2024-02-08','Tarjeta',270000,51300,0,321300,'Pagada',8),
('F009','2024-02-09','Efectivo',120000,22800,0,142800,'Pagada',9),
('F010','2024-02-10','Transferencia',320000,60800,0,380800,'Pagada',10);

INSERT INTO detalle_factura (id_factura,id_producto,cantidad,precio_unitario,subtotal) VALUES
(1,1,1,280000,280000),
(2,2,1,250000,250000),
(3,3,1,220000,220000),
(4,4,1,240000,240000),
(5,5,1,300000,300000),
(6,6,1,130000,130000),
(7,7,1,230000,230000),
(8,8,1,270000,270000),
(9,9,1,120000,120000),
(10,10,1,320000,320000);

INSERT INTO movimiento_inventario (fecha,tipo_movimiento,cantidad,referencia,id_producto) VALUES
('2024-02-01','SALIDA',1,'Venta F001',1),
('2024-02-02','SALIDA',1,'Venta F002',2),
('2024-02-03','SALIDA',1,'Venta F003',3),
('2024-02-04','SALIDA',1,'Venta F004',4),
('2024-02-05','SALIDA',1,'Venta F005',5),
('2024-02-06','SALIDA',1,'Venta F006',6),
('2024-02-07','SALIDA',1,'Venta F007',7),
('2024-02-08','SALIDA',1,'Venta F008',8),
('2024-02-09','SALIDA',1,'Venta F009',9),
('2024-02-10','SALIDA',1,'Venta F010',10);