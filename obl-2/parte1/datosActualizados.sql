-- Inserciones en Especie
INSERT INTO Especie (nombre) VALUES ('Bestia');
INSERT INTO Especie (nombre) VALUES ('Humano');
INSERT INTO Especie (nombre) VALUES ('Espíritu');
INSERT INTO Especie (nombre) VALUES ('Demonio');

-- Inserciones en TipoHabilidad
INSERT INTO TipoHabilidad (nombre) VALUES ('Ataque');
INSERT INTO TipoHabilidad (nombre) VALUES ('Defensa');
INSERT INTO TipoHabilidad (nombre) VALUES ('Magia');

-- Inserciones en TipoMision
INSERT INTO TipoMision (nombre) VALUES ('Principal');
INSERT INTO TipoMision (nombre) VALUES ('Secundaria');
INSERT INTO TipoMision (nombre) VALUES ('Especial');

-- Inserciones en TipoEnemigo
INSERT INTO TipoEnemigo (nombre) VALUES ('Normal');
INSERT INTO TipoEnemigo (nombre) VALUES ('Elite');
INSERT INTO TipoEnemigo (nombre) VALUES ('Jefe');

-- Inserciones en CategoriaItem 
INSERT INTO CategoriaItem (nombre, equipable) VALUES ('Arma', 1);
INSERT INTO CategoriaItem (nombre, equipable) VALUES ('Armadura', 1);
INSERT INTO CategoriaItem (nombre, equipable) VALUES ('Consumible', 0);
INSERT INTO CategoriaItem (nombre, equipable) VALUES ('Material', 0);
INSERT INTO CategoriaItem (nombre, equipable) VALUES ('Reliquia', 0);

-- Inserciones en RarezaItem
INSERT INTO RarezaItem (nombre) VALUES ('Común');
INSERT INTO RarezaItem (nombre) VALUES ('Raro');
INSERT INTO RarezaItem (nombre) VALUES ('Épico');
INSERT INTO RarezaItem (nombre) VALUES ('Legendario');

-- Inserciones en Paises
INSERT INTO Pais (nombre, continente) VALUES ('Uruguay', 'América');
INSERT INTO Pais (nombre, continente) VALUES ('Argentina', 'América');
INSERT INTO Pais (nombre, continente) VALUES ('Brasil', 'América');
INSERT INTO Pais (nombre, continente) VALUES ('España', 'Europa');
INSERT INTO Pais (nombre, continente) VALUES ('Francia', 'Europa');
INSERT INTO Pais (nombre, continente) VALUES ('China', 'Asia');
INSERT INTO Pais (nombre, continente) VALUES ('Japón', 'Asia');
INSERT INTO Pais (nombre, continente) VALUES ('Australia', 'Oceanía');
INSERT INTO Pais (nombre, continente) VALUES ('Sudáfrica', 'África');

-- Inserciones en Jugador

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES (
    'admin@example.com',
    'Admin', 
    generar_hash('admin'), 
    TO_DATE('2025-01-01','YYYY-MM-DD'), 
    (SELECT id_pais FROM Pais WHERE nombre = 'Uruguay')
);

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES (
    'jugador1@example.com', 
    'Jugador1', 
    generar_hash('jugador1'), 
    TO_DATE('2025-02-01','YYYY-MM-DD'), 
    (SELECT id_pais FROM Pais WHERE nombre = 'Argentina')
);

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES (
    'disenador@example.com', 
    'Disenador1', 
    generar_hash('disenador1'), 
    TO_DATE('2025-03-01','YYYY-MM-DD'), 
    (SELECT id_pais FROM Pais WHERE nombre = 'Brasil')
);

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES (
    'mago@supremo.com', 
    'mago_busqueda', 
    generar_hash('mago_busqueda'), 
    TO_DATE('2024-03-15','YYYY-MM-DD'), 
    (SELECT id_pais FROM Pais WHERE nombre = 'Uruguay')
);


-- Inserciones en Personaje
INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) VALUES (2, 1, 50, 60, 30, 40, 35, 5, 1200, 10.5);
INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) VALUES (3, 2, 30, 45, 70, 20, 50, 3, 400, 5.75);

-- Inserciones en Zona (suponiendo que desbloqueada es NUMBER(1) y 1=TRUE, 0=FALSE)

INSERT INTO Zona (nombre, descripcion, tipo_terreno, limites, nivel_minimo)
VALUES (
    'Bosque Encantado',
    'Un bosque lleno de criaturas mágicas.',
    'bosque',
    Poligono(Coordenada(0, 0), Coordenada(100, 0), Coordenada(100, 100), Coordenada(0, 100)),
    1
);

INSERT INTO Zona (nombre, descripcion, tipo_terreno, limites, nivel_minimo)
VALUES (
    'Caverna del Dragón',
    'El hogar del temido dragón.',
    'montaña',
    Poligono(Coordenada(101, 0), Coordenada(200, 0), Coordenada(200, 100), Coordenada(101, 100)),
    10
);

-- Inserciones en Habilidad
INSERT INTO Habilidad (nombre, id_tipo, nivel_minimo, energia_consumida) VALUES ('Golpe fuerte', 1, 1, 10);
INSERT INTO Habilidad (nombre, id_tipo, nivel_minimo, energia_consumida) VALUES ('Escudo mágico', 2, 2, 15);
INSERT INTO Habilidad (nombre, id_tipo, nivel_minimo, energia_consumida) VALUES ('Bola de fuego', 3, 5, 20);
INSERT INTO Habilidad (nombre, id_tipo, nivel_minimo, energia_consumida) VALUES ('Bola de Hielo', 3, 5, 20);

-- Inserciones en Mision
INSERT INTO Mision (codigo, nombre, descripcion, id_tipo, id_zona, nivel_minimo, recompensa_exp) VALUES ('M001', 'Comienzo del viaje', 'Ayuda al aldeano.', 1, 1, 1, 100);
INSERT INTO Mision (codigo, nombre, descripcion, id_tipo, id_zona, nivel_minimo, recompensa_exp) VALUES ('M002', 'Derrota al dragón', 'Vence al jefe final.', 1, 2, 10, 1000);
INSERT INTO Mision (codigo, nombre, descripcion, id_tipo, id_zona, nivel_minimo, recompensa_exp) VALUES ('M003', 'Explora la cueva', 'Investiga la cueva misteriosa.', 1, 2, 5, 500);
INSERT INTO Mision (codigo, nombre, descripcion, id_tipo, id_zona, nivel_minimo, recompensa_exp) VALUES ('M004', 'Explora la mazmorra', 'Investiga la mazmorra.', 1, 2, 5, 500);

-- Inserciones en Prerrequisito
INSERT INTO Prerrequisito (codigo_mision, codigo_previa) VALUES ('M002', 'M001');
INSERT INTO Prerrequisito (codigo_mision, codigo_previa) VALUES ('M003', 'M002');
INSERT INTO Prerrequisito (codigo_mision, codigo_previa) VALUES ('M004', 'M003');

-- Inserciones en HabilidadDesbloqueada
INSERT INTO HabilidadDesbloqueada (id_habilidad, codigo_mision) VALUES (3, 'M002');
INSERT INTO HabilidadDesbloqueada (id_habilidad, codigo_mision) VALUES (4, 'M004');

-- Inserciones en Enemigo
INSERT INTO Enemigo (nombre, id_tipo, nivel, zona_id) VALUES ('Goblin Verde', 1, 2, 1);
INSERT INTO Enemigo (nombre, id_tipo, nivel, zona_id) VALUES ('Dragón Rojo', 2, 15, 2);

-- Inserciones en Item (suponiendo que intercambiable es NUMBER(1))
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Espada de hierro', 1, 1, 1, 'Daño +5', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Armadura de cuero', 2, 1, 1, 'Defensa +3', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Poción de vida', 3, 1, 1, 'Restaura 50HP', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Espada de plata', 1, 2, 5, 'Daño +10', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Armadura de hierro', 2, 2, 5, 'Defensa +8', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Amuleto de fuerza', 5, 3, 8, 'Fuerza +5', 0);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Espada legendaria', 1, 4, 15, 'Daño +20', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Armadura celestial', 2, 4, 15, 'Defensa +15', 1);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('anillo de teletransportación', 4, 2, 5, 'Permite viajar a cualquier zona', 0);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Anillo de agilidad', 5, 3, 8, 'Agilidad +5', 0);
INSERT INTO Item (nombre, id_categoria, id_rareza, nivel_minimo, caracteristicas, intercambiable) VALUES ('Anillo de fuerza', 5, 3, 8, 'Fuerza +5', 0);

-- Inserciones en Botin
INSERT INTO Botin (id_enemigo, id_item, cantidad) VALUES (1, 1, 1);
INSERT INTO Botin (id_enemigo, id_item, cantidad) VALUES (1, 3, 2);
INSERT INTO Botin (id_enemigo, id_item, cantidad) VALUES (2, 2, 1);

-- Inserciones en HabilidadJefe
INSERT INTO HabilidadJefe (id_enemigo, id_habilidad) VALUES (2, 3);

-- Inserciones en MisionJefe
INSERT INTO MisionJefe (id_enemigo, codigo_mision) VALUES (2, 'M002');

-- Inserciones en Inventario
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (1, 1, 1);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (1, 2, 1);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (1, 3, 5);

-- Inserciones en Equipado
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (1, 1, 'arma');
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (1, 2, 'armadura');


-- Inserciones en MisionPersonaje
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (1, 'M001', 'Completada', TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (1, 'M002', 'En progreso', TO_DATE('2025-01-16', 'YYYY-MM-DD'));
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (1, 'M003', 'No iniciada', TO_DATE('2025-01-14', 'YYYY-MM-DD'));



-- Inserciones en HabilidadPersonaje
INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) VALUES (1, 1);
INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) VALUES (1, 2);

-- Inserciones en RecompensaMision
INSERT INTO RecompensaMision (codigo_mision, id_item, cantidad) VALUES ('M001', 3, 2);
INSERT INTO RecompensaMision (codigo_mision, id_item, cantidad) VALUES ('M002', 2, 1);

-- Inserciones en EnemigoZona
INSERT INTO EnemigoZona (id_enemigo, id_zona) VALUES (1, 1);
INSERT INTO EnemigoZona (id_enemigo, id_zona) VALUES (2, 2);

-- Inserciones en MisionDesbloqueaZona
INSERT INTO MisionDesbloqueaZona (codigo_mision, id_zona) VALUES ('M001', 1);
INSERT INTO MisionDesbloqueaZona (codigo_mision, id_zona) VALUES ('M002', 2);
INSERT INTO MisionDesbloqueaZona (codigo_mision, id_zona) VALUES ('M002', 1);



-- Datos de prueba
INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario21@ejemplo.com', 'usuario21', generar_hash('pass21'), TO_DATE('2024-02-01','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Uruguay'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario22@ejemplo.com', 'usuario22', generar_hash('pass22'), TO_DATE('2024-03-15','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Argentina'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario23@ejemplo.com', 'usuario23', generar_hash('pass23'), TO_DATE('2024-04-10','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Brasil'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario24@ejemplo.com', 'usuario24', generar_hash('pass24'), TO_DATE('2024-05-20','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Uruguay'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario25@ejemplo.com', 'usuario25', generar_hash('pass25'), TO_DATE('2024-06-15','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Argentina'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario26@ejemplo.com', 'usuario26', generar_hash('pass26'), TO_DATE('2024-07-10','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Brasil'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario27@ejemplo.com', 'usuario27', generar_hash('pass27'), TO_DATE('2024-08-05','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Uruguay'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario28@ejemplo.com', 'usuario28', generar_hash('pass28'), TO_DATE('2024-09-12','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Argentina'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario29@ejemplo.com', 'usuario29', generar_hash('pass29'), TO_DATE('2024-10-22','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Brasil'));

INSERT INTO Jugador (correo, nombre_usuario, password_hash, fecha_registro, id_pais) 
VALUES ('usuario30@ejemplo.com', 'usuario30', generar_hash('pass30'), TO_DATE('2024-11-01','YYYY-MM-DD'), (SELECT id_pais FROM Pais WHERE nombre='Uruguay'));


-- Personajes

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario21'), (SELECT id_especie FROM Especie WHERE nombre='Bestia'), 55, 60, 50, 45, 55, 7, 1700, 12);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario22'), (SELECT id_especie FROM Especie WHERE nombre='Demonio'), 60, 65, 55, 40, 60, 8, 1800, 15);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario23'), (SELECT id_especie FROM Especie WHERE nombre='Espíritu'), 50, 70, 60, 55, 70, 9, 1900, 20);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario24'), (SELECT id_especie FROM Especie WHERE nombre='Bestia'), 52, 55, 55, 50, 50, 6, 1500, 13);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario25'), (SELECT id_especie FROM Especie WHERE nombre='Demonio'), 65, 62, 53, 48, 58, 7, 1600, 14);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario26'), (SELECT id_especie FROM Especie WHERE nombre='Espíritu'), 55, 60, 57, 52, 65, 8, 1750, 18);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario27'), (SELECT id_especie FROM Especie WHERE nombre='Bestia'), 58, 58, 52, 50, 53, 7, 1650, 16);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario28'), (SELECT id_especie FROM Especie WHERE nombre='Demonio'), 61, 63, 55, 49, 59, 8, 1700, 19);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario29'), (SELECT id_especie FROM Especie WHERE nombre='Espíritu'), 59, 65, 56, 53, 62, 9, 1800, 20);

INSERT INTO Personaje (id_jugador, id_especie, fuerza, agilidad, inteligencia, vitalidad, resistencia, nivel, experiencia, horas_jugadas) 
VALUES ((SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario30'), (SELECT id_especie FROM Especie WHERE nombre='Bestia'), 60, 60, 58, 55, 60, 7, 1750, 17);


-- Habilidades

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario21')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario22')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario23')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario24')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario25')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario26')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario27')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario28')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario29')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));

INSERT INTO HabilidadPersonaje (id_personaje, id_habilidad) 
VALUES ((SELECT id_personaje FROM Personaje WHERE id_jugador=(SELECT id_jugador FROM Jugador WHERE nombre_usuario='usuario30')), 
        (SELECT id_habilidad FROM Habilidad WHERE nombre='Bola de fuego'));


-- inventario
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (4, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (5, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (6, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (7, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (8, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (9, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (10, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (11, 3, 3);
INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (12, 3, 3);

INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (3, 'M001', 'Completada', TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (3, 'M002', 'No iniciada', TO_DATE('2025-01-14', 'YYYY-MM-DD'));
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (3, 'M003', 'No iniciada', TO_DATE('2025-01-14', 'YYYY-MM-DD'));
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (3, 'M004', 'No iniciada', TO_DATE('2025-01-14', 'YYYY-MM-DD'));


INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (2, 'M001', 'Completada', TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO MisionPersonaje (id_personaje, codigo_mision, estado, fecha_cambio_estado) VALUES (2, 'M002', 'No iniciada', TO_DATE('2025-01-15', 'YYYY-MM-DD'));

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (2, 5, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (2, 5, 'armadura');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (3, 6, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (3, 6, 'amuleto');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (4, 7, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (4, 7, 'arma');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (5, 8, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (5, 8, 'armadura');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (6, 9, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (6, 9, 'anillo');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (7, 10, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (7, 10, 'anillo');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (8, 11, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (8, 11, 'anillo');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (10, 4, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (10, 4, 'amuleto');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (11, 4, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (11, 4, 'amuleto');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (8, 4, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (8, 4, 'amuleto');

INSERT INTO Inventario (id_personaje, id_item, cantidad) VALUES (8, 5, 1);
INSERT INTO Equipado (id_personaje, id_item, slot) VALUES (8, 5, 'armadura');

SET SERVEROUTPUT ON;