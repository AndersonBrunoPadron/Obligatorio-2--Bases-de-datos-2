
--Solo se pueden equipar ítems que estén en el inventario (funciona)
CREATE OR REPLACE TRIGGER trg_equip_en_inventario
BEFORE INSERT OR UPDATE ON Equipado
FOR EACH ROW
DECLARE
    v_item_en_inventario NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_item_en_inventario
    FROM Inventario
    WHERE id_personaje = :NEW.id_personaje
        AND id_item = :NEW.id_item;
    
    IF v_item_en_inventario = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'El item no existe en el inventario');
    END IF;
END;
/


-- Cada enemigo jefe debe tener al menos una habilidad (funcionando)
CREATE OR REPLACE TRIGGER trg_jefe_tiene_habilidad
AFTER INSERT OR UPDATE ON MisionJefe
FOR EACH ROW
DECLARE
    v_habilidades NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_habilidades
    FROM HabilidadJefe
    WHERE id_enemigo = :NEW.id_enemigo;

    IF v_habilidades = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Un enemigo jefe debe tener al menos una habilidad');
    END IF;
END;
/

-- Solo habilidades desbloqueadas por nivel o misión pueden usarse (funcionando)
CREATE OR REPLACE TRIGGER trg_habilidad_desbloqueada
BEFORE INSERT ON HabilidadPersonaje
FOR EACH ROW
DECLARE
    v_nivel_personaje NUMBER;
    v_nivel_minimo_habilidad NUMBER;
    v_habilidad_por_mision NUMBER;
    v_mision_completada NUMBER;
BEGIN
    SELECT nivel INTO v_nivel_personaje
    FROM Personaje
    WHERE id_personaje = :NEW.id_personaje;

    SELECT nivel_minimo INTO v_nivel_minimo_habilidad
    FROM Habilidad
    WHERE id_habilidad = :NEW.id_habilidad;

    IF v_nivel_personaje < v_nivel_minimo_habilidad THEN
        RAISE_APPLICATION_ERROR(-20005, 'Habilidad bloqueada por nivel');
    END IF;

    SELECT COUNT(*) INTO v_habilidad_por_mision
    FROM HabilidadDesbloqueada
    WHERE id_habilidad = :NEW.id_habilidad;

    IF v_habilidad_por_mision > 0 THEN
        SELECT COUNT(*) INTO v_mision_completada
        FROM HabilidadDesbloqueada hd
        JOIN MisionPersonaje mp ON hd.codigo_mision = mp.codigo_mision
        WHERE hd.id_habilidad = :NEW.id_habilidad
            AND mp.id_personaje = :NEW.id_personaje
            AND mp.estado = 'Completada';
        
        IF v_mision_completada = 0 THEN
            RAISE_APPLICATION_ERROR(-20006, 'Habilidad bloqueada por mision no completada');
        END IF;
    END IF;
END;
/

-- Una mision solo puede completarse si su estado anterior no era 'Completada'
CREATE OR REPLACE TRIGGER trg_mision_completada
BEFORE UPDATE ON MisionPersonaje
FOR EACH ROW
BEGIN
    -- Solo si el nuevo estado es 'Completada' y antes no lo era
    IF :NEW.estado = 'Completada' AND :OLD.estado != 'Completada' THEN
        :NEW.fecha_cambio_estado := SYSDATE;
    END IF;
END;
/
    

CREATE OR REPLACE PROCEDURE iniciar_mision (
  p_id_personaje   IN NUMBER,
  p_codigo_mision  IN VARCHAR2
)
AUTHID DEFINER
IS
  v_existe NUMBER;
BEGIN


  -- Validar si faltan misiones previas
  SELECT CASE WHEN EXISTS (
    SELECT 1
    FROM Prerrequisito pr
    WHERE pr.codigo_mision = p_codigo_mision
      AND NOT EXISTS (
        SELECT 1
        FROM MisionPersonaje mp
        WHERE mp.id_personaje = p_id_personaje
          AND mp.codigo_mision = pr.codigo_previa
          AND mp.estado = 'Completada'
      )
  ) THEN 1 ELSE 0 END
  INTO v_existe
  FROM dual;

  IF v_existe = 1 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Faltan prerrequisitos para esta misión');
  END IF;
  
  -- Validar si ya hay una misión en progreso
  SELECT CASE WHEN EXISTS (
    SELECT 1
    FROM MisionPersonaje
    WHERE id_personaje = p_id_personaje AND estado = 'En progreso'
  ) THEN 1 ELSE 0 END
  INTO v_existe
  FROM dual;

  IF v_existe = 1 THEN
    RAISE_APPLICATION_ERROR(-20002, 'El personaje ya tiene una misión en progreso');
  END IF;

  -- Si todo bien, actualizar el estado
  UPDATE MisionPersonaje
  SET estado = 'En progreso',
      fecha_cambio_estado = SYSTIMESTAMP
  WHERE id_personaje = p_id_personaje
    AND codigo_mision = p_codigo_mision;
END;
/


GRANT EXECUTE ON iniciar_mision TO jugador;