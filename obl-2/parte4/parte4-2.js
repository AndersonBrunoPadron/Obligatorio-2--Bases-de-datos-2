db.Personaje.aggregate([
  {
    $match: { "estadisticas.progresoGeneral": { $lte: 60 }}
  },
  {
    $project: {
      id_personaje: "$_id",
      nombrePersonaje: 1,
      enemigos_derrotados: "$estadisticas.enemigosDerrotados"
    }
  },
  { $sort: { enemigos_derrotados: -1 }},
  { $limit: 5 }
]);