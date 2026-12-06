class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.activity,
    this.favoriteCount = 0,
  });

  final String id;
  final String name;
  final String location;
  final String description;
  final String activity;
  final int favoriteCount;
}

const destinations = [
  Destination(
    id: 'oeschinen',
    name: 'Lago Oeschinen',
    location: 'Kandersteg, Suiza',
    description:
        'Un lago alpino rodeado por las montañas del Oberland bernés. '
        'Desde Kandersteg se puede subir en teleférico y continuar a pie hasta el lago.',
    activity: 'Recorre el sendero desde la estación superior hasta la orilla.',
    favoriteCount: 40,
  ),
  Destination(
    id: 'quito',
    name: 'Centro Histórico de Quito',
    location: 'Pichincha, Ecuador',
    description:
        'Plazas, iglesias y calles coloniales en el casco histórico de Quito. '
        'La Plaza Grande conecta varios edificios emblemáticos del centro.',
    activity: 'Camina desde la Plaza Grande hasta la iglesia de San Francisco.',
  ),
  Destination(
    id: 'cotopaxi',
    name: 'Parque Nacional Cotopaxi',
    location: 'Cordillera de los Andes, Ecuador',
    description:
        'Un paisaje de páramo dominado por el volcán Cotopaxi. '
        'La laguna de Limpiopungo se encuentra dentro del parque.',
    activity:
        'Recorre el sendero de Limpiopungo y observa las aves de la laguna.',
  ),
  Destination(
    id: 'quilotoa',
    name: 'Laguna del Quilotoa',
    location: 'Provincia de Cotopaxi, Ecuador',
    description:
        'El agua ocupa el cráter de un volcán de los Andes ecuatorianos. '
        'El mirador ofrece una vista amplia de la laguna y sus paredes rocosas.',
    activity: 'Visita el mirador del cráter o recorre parte de su borde.',
  ),
  Destination(
    id: 'banos',
    name: 'Baños de Agua Santa',
    location: 'Tungurahua, Ecuador',
    description:
        'Ciudad situada al pie del Tungurahua, con aguas termales y acceso '
        'a la Ruta de las Cascadas hacia Río Verde.',
    activity: 'Visita el Pailón del Diablo en la parroquia de Río Verde.',
  ),
  Destination(
    id: 'mindo',
    name: 'Bosque nublado de Mindo',
    location: 'Pichincha, Ecuador',
    description:
        'El bosque nublado del noroccidente de Pichincha alberga colibríes, '
        'orquídeas y senderos con cascadas.',
    activity: 'Observa aves en un recorrido guiado por el bosque.',
  ),
  Destination(
    id: 'cuenca',
    name: 'Centro Histórico de Cuenca',
    location: 'Azuay, Ecuador',
    description:
        'El centro reúne casas patrimoniales, mercados y plazas. '
        'Las cúpulas azules de la Catedral Nueva sobresalen junto al parque Calderón.',
    activity: 'Pasea por el parque Calderón y baja al río Tomebamba.',
  ),
  Destination(
    id: 'cajas',
    name: 'Parque Nacional Cajas',
    location: 'Azuay, Ecuador',
    description:
        'Humedales y lagunas de origen glaciar se extienden por el páramo '
        'al oeste de Cuenca. La laguna Toreadora es uno de sus puntos de acceso.',
    activity: 'Explora los alrededores de la laguna Toreadora.',
  ),
  Destination(
    id: 'tortuga',
    name: 'Bahía Tortuga',
    location: 'Isla Santa Cruz, Galápagos, Ecuador',
    description:
        'Una playa de arena blanca comunicada con Puerto Ayora por un sendero. '
        'En la costa se pueden observar iguanas marinas y aves.',
    activity: 'Camina hasta Playa Mansa siguiendo la señalización.',
  ),
  Destination(
    id: 'ingapirca',
    name: 'Complejo arqueológico de Ingapirca',
    location: 'Cañar, Ecuador',
    description:
        'El conjunto conserva vestigios cañaris e incas. '
        'El Templo del Sol destaca por su planta elíptica y su trabajo en piedra.',
    activity: 'Recorre el complejo para conocer las huellas de ambas culturas.',
  ),
  Destination(
    id: 'malecon',
    name: 'Malecón 2000',
    location: 'Guayaquil, Guayas, Ecuador',
    description:
        'Paseo urbano junto al río Guayas con jardines y espacios culturales. '
        'En el recorrido se encuentra la Rotonda, monumento a Bolívar y San Martín.',
    activity: 'Camina desde la Rotonda hacia el barrio Las Peñas.',
  ),
];
