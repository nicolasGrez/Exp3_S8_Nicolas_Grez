SHOW USER;

CREATE TABLE REGION (
    id_region NUMBER(4) PRIMARY KEY,
    nom_region VARCHAR2(255) NOT NULL
);

CREATE TABLE COMUNA (
    id_comuna NUMBER(4) PRIMARY KEY,
    nom_comuna VARCHAR2(100) NOT NULL,
    cod_region NUMBER(4) NOT NULL,
    CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region) REFERENCES REGION(id_region)
);

CREATE TABLE PROVEEDOR (
    id_proveedor NUMBER(5) PRIMARY KEY,
    nombre_proveedor VARCHAR2(150) NOT NULL,
    rut_proveedor VARCHAR2(10) NOT NULL,
    telefono VARCHAR2(10),
    email VARCHAR2(200),
    direccion VARCHAR2(255),
    cod_comuna NUMBER(4) NOT NULL,
    CONSTRAINT PROVEEDOR_FK_COMUNA FOREIGN KEY (cod_comuna) REFERENCES COMUNA(id_comuna)
);

CREATE TABLE MARCA (
    id_marca NUMBER(3) PRIMARY KEY,
    nombre_marca VARCHAR2(25) NOT NULL
);

CREATE TABLE CATEGORIA (
    id_categoria NUMBER(3) PRIMARY KEY,
    nombre_categoria VARCHAR2(255) NOT NULL
);

CREATE TABLE AFP (
    id_afp NUMBER(5) GENERATED ALWAYS AS IDENTITY
    START WITH 210
    MINVALUE 210
    NOMAXVALUE
    INCREMENT BY 6
    NOT NULL,
    nom_afp VARCHAR2(255) NOT NULL,
    CONSTRAINT AFP_PK PRIMARY KEY (id_afp)
);

CREATE TABLE SALUD (
    id_salud NUMBER(4) PRIMARY KEY,
    nom_salud VARCHAR2(40) NOT NULL
);

CREATE TABLE EMPLEADO (
    id_empleado NUMBER(4) PRIMARY KEY,
    rut_empleado VARCHAR2(10) NOT NULL,
    nombre_empleado VARCHAR2(25) NOT NULL,
    apellido_paterno VARCHAR2(25) NOT NULL,
    apellido_materno VARCHAR2(25),
    fecha_contratacion DATE NOT NULL,
    sueldo_base NUMBER(10) NOT NULL,
    bono_jefatura NUMBER(10),
    activo CHAR(1) NOT NULL,
    tipo_empleado VARCHAR2(20) NOT NULL,
    cod_empleado NUMBER(4),
    cod_salud NUMBER(4) NOT NULL,
    cod_afp NUMBER(5) NOT NULL,
    CONSTRAINT EMPLEADO_FK_SALUD FOREIGN KEY (cod_salud) REFERENCES SALUD(id_salud),
    CONSTRAINT EMPLEADO_FK_AFP FOREIGN KEY (cod_afp) REFERENCES AFP(id_afp),
    CONSTRAINT EMPLEADO_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE ADMINISTRATIVO (
    id_empleado NUMBER(4) PRIMARY KEY,
    CONSTRAINT ADMIN_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENDEDOR (
    id_empleado NUMBER(4) PRIMARY KEY,
    comision_venta NUMBER(5,2),
    CONSTRAINT VENDEDOR_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE MEDIO_PAGO (
    id_mpago NUMBER(3) PRIMARY KEY,
    nombre_pago VARCHAR2(50) NOT NULL
);

CREATE TABLE VENTA (
    id_venta NUMBER(4) GENERATED ALWAYS AS IDENTITY
    START WITH 5050
    MINVALUE 5050
    NOMAXVALUE
    INCREMENT BY 3
    NOT NULL,
    fecha_venta DATE NOT NULL,
    total_venta NUMBER(10) NOT NULL,
    cod_mpago NUMBER(3) NOT NULL,
    cod_empleado NUMBER(4) NOT NULL,
    CONSTRAINT VENTA_PK PRIMARY KEY (id_venta),
    CONSTRAINT VENTA_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado),
    CONSTRAINT VENTA_FK_MEDIO_PAGO FOREIGN KEY (cod_mpago) REFERENCES MEDIO_PAGO(id_mpago)
);

CREATE TABLE PRODUCTO (
    id_producto NUMBER(4) PRIMARY KEY,
    nombre_producto VARCHAR2(100) NOT NULL,
    precio_unitario NUMBER(7) NOT NULL,
    origen_nacional CHAR(1) NOT NULL,
    stock_minimo NUMBER(3),
    activo CHAR(1) NOT NULL,
    cod_marca NUMBER(3) NOT NULL,
    cod_categoria NUMBER(3) NOT NULL,
    cod_proveedor NUMBER(5) NOT NULL,
    CONSTRAINT PRODUCTO_FK_MARCA FOREIGN KEY (cod_marca) REFERENCES MARCA(id_marca),
    CONSTRAINT PRODUCTO_FK_CATEGORIA FOREIGN KEY (cod_categoria) REFERENCES CATEGORIA(id_categoria),
    CONSTRAINT PRODUCTO_FK_PROVEEDOR FOREIGN KEY (cod_proveedor) REFERENCES PROVEEDOR(id_proveedor)
);

CREATE TABLE DETALLE_VENTA (
    cod_venta NUMBER(4) NOT NULL,
    cod_producto NUMBER(4) NOT NULL,
    cantidad NUMBER(6) NOT NULL,
    PRIMARY KEY (cod_venta, cod_producto),
    CONSTRAINT DET_VENTA_FK_VENTA FOREIGN KEY (cod_venta) REFERENCES VENTA(id_venta),
    CONSTRAINT DET_VENTA_FK_PRODUCTO FOREIGN KEY (cod_producto) REFERENCES PRODUCTO(id_producto)
);

ALTER TABLE EMPLEADO
ADD CONSTRAINT EMPLEADO_CK_sueldo_base
CHECK (sueldo_base >= 400000);

ALTER TABLE VENDEDOR
ADD CONSTRAINT VENDEDOR_CK_comision_venta
CHECK (comision_venta >= 0 AND comision_venta <= 0.25);

ALTER TABLE PRODUCTO
ADD CONSTRAINT PRODUCTO_CK_stock_minimo
CHECK (stock_minimo >= 3);

ALTER TABLE PROVEEDOR
ADD CONSTRAINT PROVEEDOR_UN_email
UNIQUE (email);

ALTER TABLE MARCA
ADD CONSTRAINT MARCA_UN_nombre_marca
UNIQUE (nombre_marca);

ALTER TABLE DETALLE_VENTA
ADD CONSTRAINT DETALLE_VENTA_CK_cantidad
CHECK (cantidad >= 1);

CREATE SEQUENCE SEQ_EMPLEADO
START WITH 750
INCREMENT BY 3
MINVALUE 750
NOCACHE;

CREATE SEQUENCE SEQ_SALUD
START WITH 2050
INCREMENT BY 10
MINVALUE 2050
NOCACHE;

INSERT INTO REGION (id_region, nom_region) VALUES (1, 'Región Metropolitana');
INSERT INTO REGION (id_region, nom_region) VALUES (2, 'Valparaíso');
INSERT INTO REGION (id_region, nom_region) VALUES (3, 'Biobío');
INSERT INTO REGION (id_region, nom_region) VALUES (4, 'Los Lagos');

INSERT INTO MEDIO_PAGO VALUES (11, 'Efectivo');
INSERT INTO MEDIO_PAGO VALUES (12, 'Tarjeta Débito');
INSERT INTO MEDIO_PAGO VALUES (13, 'Tarjeta Crédito');
INSERT INTO MEDIO_PAGO VALUES (14, 'Cheque');

INSERT INTO AFP (nom_afp) VALUES ('AFP Habitat');
INSERT INTO AFP (nom_afp) VALUES ('AFP Cuprum');
INSERT INTO AFP (nom_afp) VALUES ('AFP Provida');
INSERT INTO AFP (nom_afp) VALUES ('AFP PlanVital');

INSERT INTO SALUD VALUES (SEQ_SALUD.NEXTVAL, 'Fonasa');
INSERT INTO SALUD VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Colmena');
INSERT INTO SALUD VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Banmédica');
INSERT INTO SALUD VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Cruz Blanca');

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(750, '11111111-1', 'Marcela', 'González', 'Pérez',
 DATE '2023-01-15', 950000, 75000, 'S', 'Administrativo',
 NULL, 2050, 216);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(753, '22222222-2', 'José', 'Muñoz', 'Ramírez',
 DATE '2023-01-05', 850000, 70000, 'S', 'Vendedor',
 750, 2060, 216);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(756, '33333333-3', 'Verónica', 'Soto', 'Alarcón',
 DATE '2023-01-08', 780000, NULL, 'S', 'Vendedor',
 750, 2070, 228);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(759, '44444444-4', 'Raúl', 'Reyes', 'Fuentes',
 DATE '2023-02-01', 620000, NULL, 'S', 'Vendedor',
 753, 2080, 222);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(762, '55555555-5', 'Claudia', 'Fernández', 'Lagos',
 DATE '2023-01-10', 890000, 50000, 'S', 'Administrativo',
 NULL, 2050, 216);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(765, '66666666-6', 'Carlos', 'Navarro', 'Vega',
 DATE '2023-01-15', 650000, NULL, 'S', 'Vendedor',
 762, 2060, 228);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(768, '77777777-7', 'Javiera', 'Pino', 'Rojas',
 DATE '2023-02-01', 730000, NULL, 'S', 'Vendedor',
 762, 2070, 222);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(771, '88888888-8', 'Diego', 'Mella', 'Contreras',
 DATE '2023-02-08', 810000, 60000, 'S', 'Administrativo',
 NULL, 2080, 228);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(774, '99999999-9', 'Fernanda', 'Salas', 'Herrera',
 DATE '2023-02-15', 570000, NULL, 'S', 'Vendedor',
 753, 2060, 216);

INSERT INTO EMPLEADO
(id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
 fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
 cod_empleado, cod_salud, cod_afp)
VALUES
(777, '10101010-8', 'Tomás', 'Vidal', 'Espinoza',
 DATE '2023-02-01', 685000, NULL, 'S', 'Vendedor',
 NULL, 2050, 222);
 
INSERT INTO VENDEDOR (id_empleado, comision_venta) VALUES (753, 0.15);

INSERT INTO ADMINISTRATIVO (id_empleado) VALUES (750);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (DATE '2023-05-12', 225990, 12, 771);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (DATE '2023-10-23', 524990, 13, 777);

INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (DATE '2023-02-17', 466990, 11, 759);

--INFORME 1

SELECT 
    e.id_empleado AS IDENTIFICADOR,
    e.nombre_empleado || ' ' || e.apellido_paterno || ' ' || e.apellido_materno AS "NOMBRE COMPLETO",
    e.sueldo_base AS SALARIO,
    e.bono_jefatura AS BONIFICACION,
    (e.sueldo_base + e.bono_jefatura) AS "SALARIO SIMULADO"
FROM EMPLEADO e
WHERE e.activo = 'S'
  AND e.bono_jefatura IS NOT NULL
ORDER BY (e.sueldo_base + e.bono_jefatura) DESC,
         e.apellido_paterno DESC;
         
--INFORME 2

SELECT 
    e.nombre_empleado || ' ' || e.apellido_paterno || ' ' || e.apellido_materno AS EMPLEADO,
    e.sueldo_base AS SUELDO,
    (e.sueldo_base * 0.08) AS "POSIBLE AUMENTO",
    (e.sueldo_base + (e.sueldo_base * 0.08)) AS "SALARIO SIMULADO"
FROM EMPLEADO e
WHERE e.sueldo_base BETWEEN 550000 AND 800000
  AND e.activo = 'S'
ORDER BY e.sueldo_base ASC;

 
 