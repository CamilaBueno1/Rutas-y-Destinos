enum PlaceCategory { trail, park, lake, waterfall, heritage }

class TouristPlace {
  const TouristPlace({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.image,
    required this.description,
    required this.activity,
    this.initialFavorites = 0,
    this.isFavorited = true,
    this.phone,
  });

  final String id;
  final String name;
  final String location;
  final Set<PlaceCategory> category;
  final String image;
  final String description;
  final String activity;
  final int initialFavorites;
  final bool isFavorited;
  final String? phone;

  int get favoriteBase => initialFavorites - (isFavorited ? 1 : 0);
}

const List<TouristPlace> destinations = [
  TouristPlace(
    id: 'oeschinen',
    name: 'Lago Oeschinen',
    location: 'Kandersteg, Suiza',
    category: {PlaceCategory.lake, PlaceCategory.trail},
    image: 'images/lake.jpg',
    description:
        'Un lago alpino rodeado por las montañas del Oberland bernés. '
        'Desde Kandersteg se puede subir en teleférico y continuar a pie hasta el lago.',
    activity: 'Recorre el sendero desde la estación superior hasta la orilla.',
    initialFavorites: 41,
    phone: '+41336751118',
  ),
  TouristPlace(
    id: 'quito',
    name: 'Centro Histórico de Quito',
    location: 'Pichincha, Ecuador',
    category: {PlaceCategory.heritage},
    image: 'images/quito.jpg',
    description:
        'Plazas, iglesias y calles coloniales en el casco histórico de Quito. '
        'La Plaza Grande conecta varios edificios emblemáticos del centro.',
    activity: 'Camina desde la Plaza Grande hasta la iglesia de San Francisco.',
    isFavorited: false,
  ),
  TouristPlace(
    id: 'quilotoa',
    name: 'Santuario de Quilotoa',
    location: 'Cotopaxi, Andes',
    category: {PlaceCategory.lake, PlaceCategory.trail},
    image: 'images/quilotoa.jpg',
    description:
        'El agua ocupa el cráter de un volcán de los Andes ecuatorianos. '
        'El mirador ofrece una vista amplia de la laguna y sus paredes rocosas.',
    activity: 'Visita el mirador del cráter o recorre parte de su borde.',
    initialFavorites: 74,
  ),
  TouristPlace(
    id: 'mitad',
    name: 'Mitad del Mundo',
    location: 'Quito, Pichincha',
    category: {PlaceCategory.heritage},
    image: 'images/mitad.jpg',
    description:
        'El conjunto de San Antonio de Pichincha reúne el monumento a la Mitad del Mundo '
        'y espacios dedicados a la historia de las mediciones geográficas.',
    activity: 'Recorre la plaza y visita las exposiciones del monumento.',
    initialFavorites: 58,
  ),
  TouristPlace(
    id: 'banos',
    name: 'Cascada Pailón del Diablo',
    location: 'Baños, Tungurahua',
    category: {PlaceCategory.waterfall, PlaceCategory.trail},
    image: 'images/banos.jpg',
    description:
        'La cascada cae en una garganta rocosa del río Verde, en la Ruta de las Cascadas. '
        'Los senderos del sector ofrecen vistas desde distintos ángulos.',
    activity: 'Observa la cascada desde los miradores señalizados.',
    initialFavorites: 63,
  ),
  TouristPlace(
    id: 'cotopaxi',
    name: 'Parque Nacional Cotopaxi',
    location: 'Cotopaxi, Andes',
    category: {PlaceCategory.park, PlaceCategory.trail},
    image: 'images/cotopaxi.jpg',
    description:
        'Un paisaje de páramo dominado por el volcán Cotopaxi. '
        'La laguna de Limpiopungo se encuentra dentro del parque.',
    activity:
        'Recorre el sendero de Limpiopungo y observa las aves de la laguna.',
    initialFavorites: 52,
  ),
  TouristPlace(
    id: 'tortuga',
    name: 'Islas Galápagos - Bahía Tortuga',
    location: 'Santa Cruz',
    category: {PlaceCategory.trail},
    image: 'images/tortuga.jpg',
    description:
        'Una playa de arena blanca comunicada con Puerto Ayora por un sendero. '
        'En la costa se pueden observar iguanas marinas y aves.',
    activity: 'Camina hasta Playa Mansa siguiendo la señalización.',
    initialFavorites: 92,
  ),
  TouristPlace(
    id: 'cajas',
    name: 'Parque Nacional Cajas',
    location: 'Azuay, Andes',
    category: {PlaceCategory.park, PlaceCategory.lake, PlaceCategory.trail},
    image: 'images/cajas.jpg',
    description:
        'Humedales y lagunas de origen glaciar se extienden por el páramo '
        'al oeste de Cuenca. La laguna Toreadora es uno de sus puntos de acceso.',
    activity: 'Explora los alrededores de la laguna Toreadora.',
    initialFavorites: 47,
  ),
  TouristPlace(
    id: 'san_rafael',
    name: 'Cascada San Rafael',
    location: 'Sucumbíos, Amazonía',
    category: {PlaceCategory.waterfall},
    image: 'images/san_rafael.jpg',
    description:
        'La cascada San Rafael se encontraba en el río Coca y desapareció en 2020. '
        'La fotografía es histórica y muestra la caída de agua antes del colapso.',
    activity: 'Consulta el registro histórico para conocer cómo cambió el paisaje del río Coca.',
    initialFavorites: 39,
  ),
  TouristPlace(
    id: 'cuenca',
    name: 'Cuenca Centro Histórico',
    location: 'Azuay, Ecuador',
    category: {PlaceCategory.heritage},
    image: 'images/cuenca.jpg',
    description:
        'El centro reúne casas patrimoniales, mercados y plazas. '
        'Las cúpulas azules de la Catedral Nueva sobresalen junto al parque Calderón.',
    activity: 'Pasea por el parque Calderón y baja al río Tomebamba.',
    initialFavorites: 61,
  ),
];
