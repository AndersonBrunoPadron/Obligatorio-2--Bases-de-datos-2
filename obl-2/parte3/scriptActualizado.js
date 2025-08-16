db.CatalogoLogros.insertMany([
  {
    _id: "explorador_profundo",
    nombre: "Explorador Profundo",
    descripcion: "Descubriste una zona oculta bajo el templo",
    puntosDeExperiencia: 300,
    tipoDesafio: "exploracionDeZona",
    esSecreto: false
  },
  {
    _id: "iniciado_historia",
    nombre: "Iniciado en la Historia",
    descripcion: "Completaste el primer capítulo de la historia",
    puntosDeExperiencia: 200,
    tipoDesafio: "progresoDeHistoria",
    esSecreto: false
  },
  {
    _id: "vencedor_jefe_lobo",
    nombre: "Vencedor del Jefe Lobo",
    descripcion: "Derrotaste al Jefe Lobo en las Ruinas del Este",
    puntosDeExperiencia: 500,
    tipoDesafio: "jefeDerrotado",
    esSecreto: false
  },
  {
    _id: "buscador_de_secretos",
    nombre: "Buscador de Secretos",
    descripcion: "Encontraste una cueva oculta sin ayuda",
    puntosDeExperiencia: 350,
    tipoDesafio: "exploracionDeZona",
    esSecreto: true
  },
  {
    _id: "superviviente_fallido",
    nombre: "Superviviente Fallido",
    descripcion: "Moriste 10 veces en una hora",
    puntosDeExperiencia: 50,
    tipoDesafio: "otro",
    esSecreto: false
  }
]);


db.Personaje.insertOne({
  _id: ObjectId(),
  nombrePersonaje: "Wukong",
  logros: [
    {
      _id: "explorador_profundo",
      nombre: "Explorador Profundo",
      descripcion: "Descubriste una zona oculta bajo el templo",
      puntosDeExperiencia: 300,
      tipoDesafio: "exploracionDeZona",
      esSecreto: false,
      fechaDesbloqueo: ISODate("2025-06-04T10:00:00Z"),
      horasJugadasAlObtener: 9
    },
    {
      _id: "iniciado_historia",
      nombre: "Iniciado en la Historia",
      descripcion: "Completaste el primer capítulo de la historia",
      puntosDeExperiencia: 200,
      tipoDesafio: "progresoDeHistoria",
      esSecreto: false,
      fechaDesbloqueo: ISODate("2025-06-04T09:00:00Z"),
      horasJugadasAlObtener: 2
    }
  ],
  estadisticas: {
    enemigosDerrotados: 120,
    misionesCompletadas: 5,
    muertesSufridas: 3,
    horasJugadas: 9.5,
    progresoGeneral: 45.0
  }
});

db.Personaje.insertOne({
  _id: ObjectId(),
  nombrePersonaje: "Artemis",
  logros: [
    {
      _id: "vencedor_jefe_lobo",
      nombre: "Vencedor del Jefe Lobo",
      descripcion: "Derrotaste al Jefe Lobo en las Ruinas del Este",
      puntosDeExperiencia: 500,
      tipoDesafio: "jefeDerrotado",
      esSecreto: false,
      fechaDesbloqueo: ISODate("2025-06-05T11:00:00Z"),
      horasJugadasAlObtener: 4
    }
  ],
  estadisticas: {
    enemigosDerrotados: 200,
    misionesCompletadas: 8,
    muertesSufridas: 1,
    horasJugadas: 12.2,
    progresoGeneral: 60.0
  }
});

db.Personaje.insertOne({
  _id: ObjectId(),
  nombrePersonaje: "Achilles",
  logros: [
    {
      _id: "buscador_de_secretos",
      nombre: "Buscador de Secretos",
      descripcion: "Encontraste una cueva oculta sin ayuda",
      puntosDeExperiencia: 350,
      tipoDesafio: "exploracionDeZona",
      esSecreto: true,
      fechaDesbloqueo: ISODate("2025-06-06T14:00:00Z"),
      horasJugadasAlObtener: 11
    },
    {
      _id: "explorador_profundo",
      nombre: "Explorador Profundo",
      descripcion: "Descubriste una zona oculta bajo el templo",
      puntosDeExperiencia: 300,
      tipoDesafio: "exploracionDeZona",
      esSecreto: false,
      fechaDesbloqueo: ISODate("2025-06-06T15:00:00Z"),
      horasJugadasAlObtener: 6
    }
  ],
  estadisticas: {
    enemigosDerrotados: 150,
    misionesCompletadas: 7,
    muertesSufridas: 5,
    horasJugadas: 11.8,
    progresoGeneral: 52.0
  }
});

db.Personaje.insertOne({
  _id: ObjectId(),
  nombrePersonaje: "Hera",
  logros: [
    {
      _id: "superviviente_fallido",
      nombre: "Superviviente Fallido",
      descripcion: "Moriste 10 veces en una hora",
      puntosDeExperiencia: 50,
      tipoDesafio: "otro",
      esSecreto: false,
      fechaDesbloqueo: ISODate("2025-06-07T16:00:00Z"),
      horasJugadasAlObtener: 4
    }
  ],
  estadisticas: {
    enemigosDerrotados: 80,
    misionesCompletadas: 3,
    muertesSufridas: 12,
    horasJugadas: 6.1,
    progresoGeneral: 28.0
  }
});
