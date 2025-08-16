CREATE OR REPLACE PROCEDURE acreditar_item_subida_nivel IS
    CURSOR personajes_elegibles IS
        SELECT DISTINCT ph.id_personaje
        FROM PersonajeHistorial ph
        JOIN (
            SELECT id_personaje, MAX(nivel) AS nivel_actual
            FROM PersonajeHistorial
            WHERE fecha >= SYSDATE - INTERVAL '24' HOUR
            GROUP BY id_personaje
        ) recientes ON ph.id_personaje = recientes.id_personaje
        JOIN (
            SELECT id_personaje, MIN(nivel) AS nivel_anterior
            FROM PersonajeHistorial
            WHERE fecha < SYSDATE - INTERVAL '24' HOUR
            GROUP BY id_personaje
        ) anteriores ON ph.id_personaje = anteriores.id_personaje
        JOIN MisionPersonaje mp ON ph.id_personaje = mp.id_personaje
        JOIN Mision m ON mp.codigo_mision = m.codigo
        WHERE recientes.nivel_actual - anteriores.nivel_anterior >= 3
          AND mp.estado = 'Completada'
          AND mp.fecha_cambio_estado >= SYSDATE - INTERVAL '24' HOUR
          AND m.id_tipo = (SELECT id_tipo FROM TipoMision WHERE nombre = 'Principal')
          AND ph.id_personaje NOT IN (SELECT id_personaje FROM ProcesamientoPersonaje);

    v_id_item     Item.id_item%TYPE;
    v_rareza_id   RarezaItem.id_rareza%TYPE;

BEGIN
    FOR personaje IN personajes_elegibles LOOP
        -- Elegir rareza aleatoria
        SELECT id_rareza
        INTO v_rareza_id
        FROM (
            SELECT id_rareza FROM RarezaItem ORDER BY DBMS_RANDOM.VALUE
        )
        WHERE ROWNUM = 1;
        -- Elegir ítem aleatorio de esa rareza
        BEGIN
            SELECT id_item
            INTO v_id_item
            FROM (
                SELECT id_item FROM Item
                WHERE id_rareza = v_rareza_id
                ORDER BY DBMS_RANDOM.VALUE
            )
            WHERE ROWNUM = 1;
            EXCEPTION
                WHEN NO_DATA_FOUND THEN
                CONTINUE;
        END;

        -- Agregar al inventario (si ya existe, sumar cantidad)
        MERGE INTO Inventario i
        USING (
            SELECT personaje.id_personaje AS id_personaje, v_id_item AS id_item FROM DUAL
        ) src
        ON (i.id_personaje = src.id_personaje AND i.id_item = src.id_item)
        WHEN MATCHED THEN
            UPDATE SET i.cantidad = i.cantidad + 1
        WHEN NOT MATCHED THEN
            INSERT (id_personaje, id_item, cantidad) VALUES (src.id_personaje, src.id_item, 1);

        -- Registrar que fue procesado
        INSERT INTO ProcesamientoPersonaje (id_personaje, fecha_procesamiento)
        VALUES (personaje.id_personaje, SYSTIMESTAMP);
    END LOOP;

    COMMIT;
    EXCEPTION
        WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/


-- hacer que se ejecute todos los dias

BEGIN
  DBMS_SCHEDULER.create_job (
    job_name        => 'JOB_ACREDITAR_ITEMS_DIARIO',
    job_type        => 'PLSQL_BLOCK',
    job_action      => 'BEGIN acreditar_item_subida_nivel; END;',
    start_date      => TRUNC(SYSTIMESTAMP + 1),  
    repeat_interval => 'FREQ=DAILY; BYHOUR=0',
    enabled         => TRUE,
    comments        => 'Ejecuta diariamente la acreditación de ítems a las 00:00'
  );
END;
/


