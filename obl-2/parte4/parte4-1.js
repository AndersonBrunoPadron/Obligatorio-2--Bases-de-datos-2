db.Personaje.aggregate([
  { $unwind: "$logros" },
  { $match: { "logros.tipoDesafio": "exploracionDeZona" }},
  {
    $group: {
      _id: { id_personaje: "$_id", nombre: "$nombrePersonaje" },
      cantidad_logros_exploracion: { $sum: 1 }
    }
  }
]);