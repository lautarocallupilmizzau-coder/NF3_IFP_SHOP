/*  ------------------------------------------------------------------------------

ACTIVIDAD UF3 - EJERCICIO 2

COMENTADRIOS:
CREATE OR REPLACE VIEW V_PRODUCTOS_PROMO AS
SELECT 
    c.ID_CLIENTE,
    p.ID_PRODUCTO,
    tp.ID_TIPO_PRODUCTO,
    SUM(dp.CANTIDAD_PRODUCTO) AS CANTIDAD_COMPRADA,
    p.NOM_PRODUCTO AS PRODUCTO,
    p.PRECIO_UNITARIO,
    tp.NOM_TIPO_PRODUCTO AS TIPO_PRODUCTO
FROM CLIENTES c
JOIN PEDIDOS pe 
    ON pe.ID_CLIENTE = c.ID_CLIENTE
JOIN DETALLES_PEDIDO dp 
    ON dp.ID_PEDIDO = pe.ID_PEDIDO
JOIN PRODUCTOS p 
    ON p.ID_PRODUCTO = dp.ID_PRODUCTO
JOIN TIPOS_PRODUCTOS tp 
    ON tp.ID_TIPO_PRODUCTO = p.ID_TIPO_PRODUCTO
GROUP BY 
    c.ID_CLIENTE,
    p.ID_PRODUCTO,
    tp.ID_TIPO_PRODUCTO,
    p.NOM_PRODUCTO,
    p.PRECIO_UNITARIO,
    tp.NOM_TIPO_PRODUCTO;
    SELECT * FROM v_productos_promo WHERE id_cliente = 3;
------------------------------------------------------------------------------  */




/*  ------------------------------------------------------------------------------

ACTIVIDAD UF3 - EJERCICIO 3

COMENTADRIOS:
 CREATE USER 'usuario_nf3'@'%' IDENTIFIED BY 'IFP_1234';
    GRANT SELECT ON ifp_shop.v_productos_promo TO 'usuario_nf3'@'%';
    FLUSH PRIVILEGES;
SELECT * FROM IFP_SHOP.V_PRODUCTOS_PROMO;

------------------------------------------------------------------------------  */

--  (escribe a continuacion las sentencias SQL que estimes oportunas)





/*  ------------------------------------------------------------------------------

ACTIVIDAD UF3 - EJERCICIO 4

COMENTADRIOS:
DELIMITER $$

CREATE FUNCTION FN_FREC_MENSUAL_PEDIDOS (p_id_cliente INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total_pedidos INT DEFAULT 0;
    DECLARE total_meses INT DEFAULT 0;
    DECLARE frecuencia DECIMAL(10,2);

    -- Total de pedidos del cliente
    SELECT COUNT(*) INTO total_pedidos
    FROM PEDIDOS
    WHERE ID_CLIENTE = p_id_cliente;

    -- Número de meses distintos en los que ha comprado
    SELECT COUNT(DISTINCT DATE_FORMAT(FECHA_PEDIDO, '%Y-%m')) INTO total_meses
    FROM PEDIDOS
    WHERE ID_CLIENTE = p_id_cliente;

    -- Evitar división por cero
    IF total_meses = 0 THEN
        RETURN 0;
    END IF;

    -- Calcular frecuencia mensual
    SET frecuencia = total_pedidos / total_meses;

    RETURN frecuencia;
END$$

DELIMITER ;
------------------------------------------------------------------------------  */

 --  (escribe a continuacion las sentencias SQL que estimes oportunas)





/*  ------------------------------------------------------------------------------

ACTIVIDAD UF3 - EJERCICIO 5

COMENTADRIOS:
DELIMITER $$

CREATE PROCEDURE PR_CREAR_VISTA_PRODUCTOS_PROMOCION()
BEGIN
    -- Borrar la vista si existe
    DROP VIEW IF EXISTS V_PRODUCTOS_PROMO;

    -- Crear la nueva vista con el campo DESCUENTO
    CREATE VIEW V_PRODUCTOS_PROMO AS
    SELECT 
        c.ID_CLIENTE,
        p.ID_PRODUCTO,
        tp.ID_TIPO_PRODUCTO,
        SUM(dp.CANTIDAD_PRODUCTO) AS CANTIDAD_COMPRADA,
        p.NOM_PRODUCTO AS PRODUCTO,
        p.PRECIO_UNITARIO,
        tp.NOM_TIPO_PRODUCTO AS TIPO_PRODUCTO,
        d.DESCUENTO
    FROM CLIENTES c
    JOIN PEDIDOS pe 
        ON pe.ID_CLIENTE = c.ID_CLIENTE
    JOIN DETALLES_PEDIDO dp 
        ON dp.ID_PEDIDO = pe.ID_PEDIDO
    JOIN PRODUCTOS p 
        ON p.ID_PRODUCTO = dp.ID_PRODUCTO
    JOIN TIPOS_PRODUCTOS tp 
        ON tp.ID_TIPO_PRODUCTO = p.ID_TIPO_PRODUCTO
    JOIN DESCUENTOS d
        ON FN_FREC_MENSUAL_PEDIDOS(c.ID_CLIENTE) BETWEEN d.MIN_FREC AND d.MAX_FREC
    GROUP BY 
        c.ID_CLIENTE,
        p.ID_PRODUCTO,
        tp.ID_TIPO_PRODUCTO,
        p.NOM_PRODUCTO,
        p.PRECIO_UNITARIO,
        tp.NOM_TIPO_PRODUCTO,
        d.DESCUENTO;
END$$

DELIMITER ;
------------------------------------------------------------------------------  */

 --  (escribe a continuacion las sentencias SQL que estimes oportunas)





/*  ------------------------------------------------------------------------------

ACTIVIDAD UF3 - EJERCICIO 6

COMENTADRIOS:
DELIMITER $$

CREATE TRIGGER TR_PEDIDOS_INS_AUDIT
BEFORE INSERT ON PEDIDOS
FOR EACH ROW
BEGIN
    SET NEW.USUARIO_CREACION = CURRENT_USER();
    SET NEW.FECHA_CREACION = CURRENT_TIMESTAMP();
    SET NEW.USUARIO_MODIFICACION = CURRENT_USER();
    SET NEW.FECHA_MODIFICACION = CURRENT_TIMESTAMP();
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER TR_PEDIDOS_UPD_AUDIT
BEFORE UPDATE ON PEDIDOS
FOR EACH ROW
BEGIN
    SET NEW.USUARIO_MODIFICACION = CURRENT_USER();
    SET NEW.FECHA_MODIFICACION = CURRENT_TIMESTAMP();
END$$

DELIMITER ;
------------------------------------------------------------------------------  */

 --  (escribe a continuacion las sentencias SQL que estimes oportunas)


