CREATE OR REPLACE PROCEDURE asignar_recompensas_mision (
    p_id_personaje IN NUMBER, 
    p_codigo_mision IN VARCHAR2
    )

IS
    v_estado VARCHAR2(20);
    v_existente NUMBER;
BEGIN
    -- Verificar que la misión esté completada por el personaje
    SELECT estado INTO v_estado
    FROM MisionPersonaje
    WHERE id_personaje = p_id_personaje
      AND UPPER(codigo_mision) = UPPER(p_codigo_mision);

    IF v_estado != 'Completada' THEN
        RAISE_APPLICATION_ERROR(-20001, 'La misión aún no ha sido completada.');
    END IF;

    -- Verificar si ya fue asignada la recompensa previamente
    SELECT COUNT(*) INTO v_existente
    FROM RecompensaAsignada
    WHERE id_personaje = p_id_personaje
      AND UPPER(codigo_mision) = UPPER(p_codigo_mision);

    IF v_existente > 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'La recompensa ya fue asignada previamente.');
    END IF;

    -- Insertar o actualizar los ítems de la recompensa en el inventario
    MERGE INTO Inventario inv
    USING (
        SELECT id_item, cantidad
        FROM RecompensaMision
        WHERE UPPER(codigo_mision) = UPPER(p_codigo_mision)
    ) rm
    ON (inv.id_personaje = p_id_personaje AND inv.id_item = rm.id_item)
    WHEN MATCHED THEN
        UPDATE SET inv.cantidad = inv.cantidad + rm.cantidad
    WHEN NOT MATCHED THEN
        INSERT (id_personaje, id_item, cantidad)
        VALUES (p_id_personaje, rm.id_item, rm.cantidad);

    -- Sumar la experiencia al personaje
    UPDATE Personaje
    SET experiencia = experiencia + (
        SELECT recompensa_exp
        FROM Mision
        WHERE UPPER(codigo) = UPPER(p_codigo_mision)
    )
    WHERE id_personaje = p_id_personaje;

    -- Registrar que la recompensa fue asignada correctamente
    INSERT INTO RecompensaAsignada (id_personaje, codigo_mision, fecha_asignacion)
    VALUES (p_id_personaje, UPPER(p_codigo_mision), SYSDATE);
END;
/

