CREATE OR REPLACE PROCEDURE intercambiar_items (
    id_personaje_1 IN NUMBER,
    id_item_1      IN NUMBER,
    cantidad_1     IN NUMBER,
    id_personaje_2 IN NUMBER,
    id_item_2      IN NUMBER,
    cantidad_2     IN NUMBER
) IS
    cantidad_actual_1     NUMBER;
    cantidad_actual_2     NUMBER;
    es_intercambiable_1   NUMBER;
    es_intercambiable_2   NUMBER;
BEGIN
    -- Verificar existencia de personajes
    DECLARE
        dummy NUMBER;
    BEGIN
        SELECT 1 INTO dummy FROM Personaje WHERE id_personaje = id_personaje_1;
        SELECT 1 INTO dummy FROM Personaje WHERE id_personaje = id_personaje_2;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Uno o ambos personajes no existen');
    END;

    -- Verificar existencia y cantidad en inventario
    SELECT cantidad INTO cantidad_actual_1
    FROM Inventario
    WHERE id_personaje = id_personaje_1 AND id_item = id_item_1;

    SELECT cantidad INTO cantidad_actual_2
    FROM Inventario
    WHERE id_personaje = id_personaje_2 AND id_item = id_item_2;

    IF cantidad_actual_1 < cantidad_1 THEN
        RAISE_APPLICATION_ERROR(-20002, 'El personaje 1 no tiene suficiente cantidad del ítem');
    END IF;

    IF cantidad_actual_2 < cantidad_2 THEN
        RAISE_APPLICATION_ERROR(-20003, 'El personaje 2 no tiene suficiente cantidad del ítem');
    END IF;

    -- Verificar que los ítems sean intercambiables
    SELECT intercambiable INTO es_intercambiable_1 FROM Item WHERE id_item = id_item_1;
    SELECT intercambiable INTO es_intercambiable_2 FROM Item WHERE id_item = id_item_2;

    IF es_intercambiable_1 = 0 OR es_intercambiable_2 = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Uno o ambos ítems no son intercambiables');
    END IF;

    -- Restar ítems originales
    UPDATE Inventario
    SET cantidad = cantidad - cantidad_1
    WHERE id_personaje = id_personaje_1 AND id_item = id_item_1;

    UPDATE Inventario
    SET cantidad = cantidad - cantidad_2
    WHERE id_personaje = id_personaje_2 AND id_item = id_item_2;

    -- Dar ítems del otro personaje
    MERGE INTO Inventario inv
    USING (SELECT id_personaje_2 AS id_personaje, id_item_1 AS id_item, cantidad_1 AS cantidad FROM DUAL) datos
    ON (inv.id_personaje = datos.id_personaje AND inv.id_item = datos.id_item)
    WHEN MATCHED THEN
        UPDATE SET inv.cantidad = inv.cantidad + datos.cantidad
    WHEN NOT MATCHED THEN
        INSERT (id_personaje, id_item, cantidad) VALUES (datos.id_personaje, datos.id_item, datos.cantidad);

    MERGE INTO Inventario inv
    USING (SELECT id_personaje_1 AS id_personaje, id_item_2 AS id_item, cantidad_2 AS cantidad FROM DUAL) datos
    ON (inv.id_personaje = datos.id_personaje AND inv.id_item = datos.id_item)
    WHEN MATCHED THEN
        UPDATE SET inv.cantidad = inv.cantidad + datos.cantidad
    WHEN NOT MATCHED THEN
        INSERT (id_personaje, id_item, cantidad) VALUES (datos.id_personaje, datos.id_item, datos.cantidad);

    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20005, 'Ítem no encontrado en inventario o tabla Item');
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/


