CREATE OR REPLACE PROCEDURE mostrar_items_mas_equipados (p_nombre_categoria IN VARCHAR2 DEFAULT NULL)

IS
    -- Cursor que obtiene los ítems más equipados, con o sin filtro
    CURSOR c_items IS
        SELECT i.id_item, i.nombre, COUNT(*) AS veces_equipado
        FROM Equipado e
        JOIN Item i ON e.id_item = i.id_item
        JOIN CategoriaItem c ON i.id_categoria = c.id_categoria
        WHERE p_nombre_categoria IS NULL OR UPPER(c.nombre) = UPPER(p_nombre_categoria)
        GROUP BY i.id_item, i.nombre
        ORDER BY veces_equipado DESC
        FETCH FIRST 10 ROWS ONLY;

    v_id_item Item.id_item%TYPE;
    v_nombre Item.nombre%TYPE;
    v_veces NUMBER;
    v_aux NUMBER;
BEGIN
    -- Validación: si se pasa un nombre de categoría, verificar que exista
    IF p_nombre_categoria IS NOT NULL THEN
        BEGIN
            SELECT 1 INTO v_aux
            FROM CategoriaItem
            WHERE UPPER(nombre) = UPPER(p_nombre_categoria);
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(-20010, 'La categoría especificada no existe.');
        END;
    END IF;

    -- Mostrar resultados
    DBMS_OUTPUT.PUT_LINE('Top 10 ítems más equipados:');
    OPEN c_items;
    LOOP
        FETCH c_items INTO v_id_item, v_nombre, v_veces;
        EXIT WHEN c_items%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_id_item || ' - Nombre: ' || v_nombre || ' - Equipado: ' || v_veces || ' veces');
    END LOOP;
    CLOSE c_items;
END;
/





