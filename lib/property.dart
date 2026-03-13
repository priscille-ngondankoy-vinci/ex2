class Property {
  final bool toSell;
  final bool toRent;
  final bool house;
  final bool flat;
  final int nbSquareMeters;
  final int nbRooms;
  final int price;

  Property({
    required this.toSell,
    required this.toRent,
    required this.house,
    required this.flat,
    required this.nbSquareMeters,
    required this.nbRooms,
    required this.price
  });
}

List<Property> createProperties() {
  final properties = [
    Property(
        toSell: true,
        toRent: false,
        house: true,
        flat: false,
        nbSquareMeters: 100,
        nbRooms: 2,
        price: 110000
    ),
    Property(
        toSell: true,
        toRent: false,
        house: false,
        flat: true,
        nbSquareMeters: 50,
        nbRooms: 1,
        price: 100000
    ),
    Property(
        toSell: false,
        toRent: true,
        house: true,
        flat: false,
        nbSquareMeters: 150,
        nbRooms: 3,
        price: 2000
    ),
    Property(
        toSell: true,
        toRent: false,
        house: true,
        flat: false,
        nbSquareMeters: 120,
        nbRooms: 2,
        price: 210000
    ),
  ];

  return properties;
}

final List<Property> defaultProperties = createProperties();





