db.Personaje.aggregate([
  { $unwind: "$logros" },
  { $match:{ "logros.horasJugadasAlObtener":{ $lte: 10 }}},
  {
    $group:{
      _id: "$logros._id",
      veces_desbloqueado:{ $sum: 1}
    }
  },
  { $sort:{ veces_desbloqueado: -1 }},
  { $limit: 5 },
  {
    $lookup:{
      from: "CatalogoLogros",
      localField: "_id",
      foreignField: "_id",
      as: "logro_info"
    }
  },
  { $unwind: "$logro_info" },
  {
    $project:{
      _id: 0,
      id_logro: "$_id",
      nombre: "$logro_info.nombre",
      veces_desbloqueado: 1
    }
  }
]);