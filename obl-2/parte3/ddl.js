use("OBL2");

db.createCollection("Personaje");

db.runCommand({
   collMod: "Personaje",
   validator: {
      $jsonSchema: {
         bsonType: "object",
         required: [ "_id", "nombrePersonaje", "logros", "estadisticas" ],
         properties: {
            _id: {
               bsonType: "objectId",
               description: "Debe ser un ObjectId válido para el jugador."
            },
            nombrePersonaje: {
               bsonType: "string",
               description: "Debe ser un string y es requerido.",
               minLength: 1,
               maxLength: 50,
               pattern: "^[A-Za-z0-9Ññ ]+$"
            },
            logros: {
               bsonType: "array",
               description: "Debe ser un array de logros desbloqueados.",
               items: {
                  bsonType: "object",
                  required: ["_id", "nombre", "descripcion", "puntosDeExperiencia", "tipoDesafio", "esSecreto", "fechaDesbloqueo" ],
                  properties: {
                     _id: {
                        bsonType: ["objectId", "string"],
                        description: "Debe ser un string válido de la definición del logro."
                     },
                     nombre: {
                        bsonType: "string",
                        description: "Nombre único del logro (string y requerido).",
                        minLength: 3,
                        maxLength: 100,
                        pattern: "^[A-Za-z0-9Ññ ]+$"
                     },
                     descripcion: {
                        bsonType: "string",
                        description: "Descripción del logro (string y requerido).",
                        minLength: 10
                     },
                     puntosDeExperiencia: {
                        bsonType: "int",
                        minimum: 0,
                        description: "Puntos de experiencia otorgados (entero >= 0 y requerido)."
                     },
                     tipoDesafio: {
                        bsonType: "string",
                        description: "Tipo de desafío asociado al logro (string y requerido).",
                        enum: ["progresoDeHistoria", "jefeDerrotado", "exploracionDeZona", "enemigosDerrotados", "misionCompletada", "otro"]
                     },
                     esSecreto: {
                        bsonType: "bool",
                        description: "Indica si el logro es secreto o no."
                     },
                     fechaDesbloqueo: {
                        bsonType: "date",
                        description: "Debe ser una fecha válida en la que se alcanzó el logro."
                     },
                     horasJugadasAlObtener: {
                        bsonType: ["double", "int", "long"],
                        minimum: 0,
                        description: "Indica las horas jugadas al momento de obtener este logro"
                     }
                  }
               }
            },
            estadisticas: {
               bsonType: "object",
               description: "Debe ser un objeto que contenga las estadísticas del juego y es requerido.",
               properties: {
                  enemigosDerrotados: {
                     bsonType: "int",
                     minimum: 0,
                     description: "Cantidad total de enemigos derrotados (entero >= 0)."
                  },
                  misionesCompletadas: {
                     bsonType: "int",
                     minimum: 0,
                     maximum: 1000,
                     description: "Número de misiones completadas (0 <= entero <= 1000)."
                  },
                  muertesSufridas: {
                     bsonType: "int",
                     minimum: 0,
                     description: "Cantidad de muertes sufridas (entero >= 0)."
                  },
                  horasJugadas: {
                     bsonType: "double",
                     minimum: 0,
                     description: "Horas jugadas acumuladas (número flotante >= 0)."
                  },
                  progresoGeneral: {
                     bsonType: ["double", "int", "long"],
                     minimum: 0,
                     maximum: 100,
                     description: "Porcentaje de progreso general en el juego (número flotante entre 0 y 100)."
                  }
               },
            }
         }
      }
   },
   validationLevel: "strict",
   validationAction: "error"
});

db.createCollection("CatalogoLogros");

db.runCommand({
   collMod: "CatalogoLogros",
   validator: {
      $jsonSchema: {
         bsonType: "object",
         required: ["_id", "nombre", "descripcion", "puntosDeExperiencia", "tipoDesafio", "esSecreto" ],
         properties: {
            _id: {
               bsonType: ["objectId", "string"],
               description: "Debe ser un ObjectId válido de la definición del logro."
            },
            nombre: {
               bsonType: "string",
               description: "Nombre único del logro (string y requerido).",
               minLength: 3,
               maxLength: 100,
               pattern: "^[A-Za-z0-9Ññ ]+$"
            },
            descripcion: {
               bsonType: "string",
               description: "Descripción del logro (string y requerido).",
               minLength: 10
            },
            puntosDeExperiencia: {
               bsonType: "int",
               minimum: 0,
               description: "Puntos de experiencia otorgados (entero >= 0 y requerido)."
            },
            tipoDesafio: {
               bsonType: "string",
               description: "Tipo de desafío asociado al logro (string y requerido).",
               enum: ["progresoDeHistoria", "jefeDerrotado", "exploracionDeZona", "enemigosDerrotados", "misionCompletada", "otro"]
            },
            esSecreto: {
               bsonType: "bool",
               description: "Indica si el logro es secreto o no."
            }
         }
      }
   },
   validationLevel: "strict",
   validationAction: "error"
});