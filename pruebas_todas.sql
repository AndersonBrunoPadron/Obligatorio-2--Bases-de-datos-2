

-- Parte 1 =========================================

-- ========================
-- trg_equip_en_inventario
-- ========================

-- Caso válido:
-- Precondición: Personaje 1 tiene el ítem 3 en inventario y no está equipado
-- Postcondición esperada: se permite insertar
INSERT INTO Equipado (id_personaje, id_item, slot) 
VALUES (1, 3, 'amuleto');


-- Caso inválido:
-- Precondición: Personaje 1 NO tiene el ítem 99 en inventario
-- Postcondición esperada: ORA-20002: El item no existe en el inventario
INSERT INTO Equipado (id_personaje, id_item, slot) 
VALUES (1, 99, 'botas');

-- ============================
-- trg_jefe_tiene_habilidad
-- ============================

-- Caso válido:
-- Precondición: HabilidadJefe contiene (id_enemigo=2)
-- Postcondición esperada: Inserción permitida
INSERT INTO MisionJefe (id_enemigo, codigo_mision) 
VALUES (2, 'M003');


-- Caso inválido:
-- Precondición: HabilidadJefe NO contiene (id_enemigo=1)
-- Postcondición esperada: ORA-20004: Un enemigo jefe debe tener al menos una habilidad
INSERT INTO MisionJefe (id_enemigo, codigo_mision) 
VALUES (1, 'M004');


-- ================================
-- trg_habilidad_desbloqueada
-- ================================

-- Caso válido (por nivel):
-- Precondición: Personaje 2 tiene nivel = 3, Habilidad 1 ("Golpe fuerte") 
-- requiere nivel 1, sin misión, y todavía no tiene esa habilidad

-- Postcondición esperada: se permite insertar
INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES (2, 1);


-- Caso inválido (por nivel):
-- Precondición: Personaje 1 tiene nivel = 5, se baja a nivel 4
--   Habilidad 4 ("Bola de Hielo") requiere nivel 5

BEGIN
    UPDATE Personaje SET nivel = 4 
    WHERE id_personaje = 1;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
END;
/

-- Postcondición esperada: ORA-20005: Habilidad bloqueada por nivel
INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES (1, 4);


-- Caso inválido (por misión):
-- Precondición: Habilidad 3 ("Bola de fuego") desbloqueada por misión M002: 
-- Habilidad bloqueada por mision no completada, Personaje 3 no completó M002

-- Postcondición esperada: ORA-20006: Habilidad bloqueada por mision no completada
INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES (3, 3);


-- ============================
-- trg_mision_completada
-- ============================

-- Caso válido:
-- Precondición: Misión M002 de personaje 1 está en 'En progreso'
-- Postcondición esperada: Estado cambia a 'Completada' y fecha_cambio_estado se actualiza a SYSDATE
BEGIN
    UPDATE MisionPersonaje
    SET estado = 'Completada'
    WHERE id_personaje = 1 AND codigo_mision = 'M002';
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
END;
/

-- =============================
-- Pruebas para iniciar_mision
-- =============================

-- Caso válido:
-- Precondición: Personaje 3 completó M001 y no tiene misión en progreso
-- y Existe registro de M002 en MisionPersonaje

-- Postcondición esperada: Estado de M002 cambia a 'En progreso'
-- fecha_cambio_estado se actualiza
BEGIN
  iniciar_mision(3, 'M002');
  COMMIT;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;
/

-- Caso inválido: ya tiene una misión en progreso
-- Precondición: Personaje 3 tiene misión M002 en estado 'En progreso'

-- Postcondición esperada: No se modifica nada
-- Error ORA-20002: El personaje ya tiene una misión en progreso
BEGIN
  iniciar_mision(3, 'M002');
  COMMIT;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;
/


-- Caso inválido: faltan prerrequisitos
-- Precondición: Personaje 3 no tiene M002 completada e 
-- intenta iniciar M003 que depende de M002

-- Postcondición esperada: No se modifica nada
--   Error ORA-20001: Faltan prerrequisitos para esta misión
BEGIN
  iniciar_mision(3, 'M003');
  COMMIT;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;
/

-- Parte 2.1 ============================================


-- =============================
-- asignar_recompensas_mision
-- =============================

-- Caso 1: válido
-- Pre: personaje 2 completó 'M001', no tiene recompensa asignada
-- Post: +2 ítems id 3 en inventario, +100 exp, registro en RecompensaAsignada
BEGIN
    asignar_recompensas_mision(2, 'M001');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;

-- Caso 2: inválido – misión no completada
-- Pre: personaje 1 no completó 'M002'
-- Post: No se modifica nada. ORA-20001: La misión aún no ha sido completada. 
BEGIN
    asignar_recompensas_mision(3, 'M003');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;

-- Caso 3: inválido – recompensa ya asignada
-- Pre: ya existe (2, 'M001') en RecompensaAsignada
-- Post: No se modifica nada. ORA-20002: La recompensa ya fue asignada previamente. 
BEGIN
    asignar_recompensas_mision(2, 'M001');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;


-- Parte 2.2 =============================================================

-- =============================
-- mostrar_items_mas_equipados
-- =============================

-- Caso 1: Sin filtro
-- Pre: hay ítems equipados
-- Post: imprime top 10 más equipados (todas las categorías)
EXEC mostrar_items_mas_equipados;

-- Caso 2: Filtro 'Arma'
-- Pre: existe categoría 'Arma' con ítems equipados
-- Post: imprime top 10 de ítems 'Arma' más equipados
EXEC mostrar_items_mas_equipados('Arma');

-- Caso 3: Filtro 'Inexistente'
-- Pre: no existe categoría 'Inexistente'
-- Post: ORA-20010: La categoría especificada no existe
EXEC mostrar_items_mas_equipados('Inexistente');


-- Parte 2.3 =============================================================

-- =============================
-- acreditar_item_subida_nivel
-- =============================

-- Preparar prueba
DELETE FROM ProcesamientoPersonaje 
WHERE id_personaje = 1;

DELETE FROM PersonajeHistorial 
WHERE id_personaje = 1;


-- Nivel viejo: hace 25 horas
INSERT INTO PersonajeHistorial (id_personaje, nivel, fecha)
VALUES (1, 2, SYSTIMESTAMP - INTERVAL '25' HOUR);

-- Nivel nuevo: hace 1 hora
INSERT INTO PersonajeHistorial (id_personaje, nivel, fecha)
VALUES (1, 6, SYSTIMESTAMP - INTERVAL '1' HOUR);

UPDATE MisionPersonaje
SET estado = 'No iniciada'
WHERE id_personaje = 1;

-- Asegurar que la misión M001 es tipo Principal
UPDATE Mision
SET id_tipo = (SELECT id_tipo FROM TipoMision WHERE nombre = 'Principal')
WHERE codigo = 'M001';

-- Poner en En progreso para permitir transición a Completada
UPDATE MisionPersonaje
SET estado = 'En progreso'
WHERE id_personaje = 1 AND codigo_mision = 'M001';

-- Cambiar a Completada → esto activa el trigger y actualiza `fecha_cambio_estado`
UPDATE MisionPersonaje
SET estado = 'Completada'
WHERE id_personaje = 1 AND codigo_mision = 'M001';

-- Caso válido
-- Pre: personaje 1 subió ≥3 niveles en 24h, completó misión principal, no procesado
-- Post: ítem aleatorio agregado, registro en ProcesamientoPersonaje
BEGIN
    acreditar_item_subida_nivel;
END;
/

-- Caso inválido
-- Pre: personaje 1 ya fue procesado (existe en ProcesamientoPersonaje)
-- Post: no se modifica nada
BEGIN
    acreditar_item_subida_nivel;
END;
/


-- Programación diaria
-- Pre: job no existe
-- Post: se crea job JOB_ACREDITAR_ITEMS_DIARIO, ejecuta cada día 00:00


-- Verificar programación
SELECT job_name, next_run_date, enabled
FROM user_scheduler_jobs
WHERE job_name = 'JOB_ACREDITAR_ITEMS_DIARIO';



-- Parte 2.4 =============================================================

-- =============================
-- intercambiar_items
-- =============================

-- Ver estado actual
SELECT * FROM Inventario 
WHERE id_personaje IN (1, 2);

-- Caso válido
-- Pre: personaje 1 tiene ítem 2 (≥1), personaje 2 tiene ítem 3 (≥1), ambos son intercambiables
-- Post: personaje 1 pierde 1 del ítem 2 y gana 1 del ítem 3; personaje 2 pierde 1 del ítem 3 y gana 1 del ítem 2
BEGIN
    intercambiar_items(
        id_personaje_1 => 1,
        id_item_1      => 2,
        cantidad_1     => 1,
        id_personaje_2 => 2,
        id_item_2      => 3,
        cantidad_2     => 1
    );
END;
/

-- Caso inválido: cantidad insuficiente
-- Pre: personaje 1 ya no tiene ítem 2 (o tiene <1)
-- Post: No se modifica nada ORA-20002: El personaje 1 no tiene suficiente cantidad del ítem.
BEGIN
    intercambiar_items(
        id_personaje_1 => 1,
        id_item_1      => 2,
        cantidad_1     => 1,
        id_personaje_2 => 2,
        id_item_2      => 3,
        cantidad_2     => 1
    );
END;
/

-- Caso inválido: ítem no existe
-- Pre: el ítem 999 no existe en la tabla Item o el personaje no lo tiene en Inventario
-- Post: No se modifica nada ORA-20005: Ítem no encontrado en inventario o tabla Item.
BEGIN
    intercambiar_items(
        id_personaje_1 => 1,
        id_item_1      => 999,
        cantidad_1     => 1,
        id_personaje_2 => 2,
        id_item_2      => 3,
        cantidad_2     => 1
    );
END;
/

-- Verificación final
SELECT * FROM Inventario WHERE id_personaje IN (1, 2);


