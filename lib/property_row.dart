import 'package:flutter/material.dart';
import './property.dart';

class PropertyRow extends StatelessWidget {
  final Property property;

  const PropertyRow({
    super.key,
    required this.property,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        "A vendre ? ${property.toSell}",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Appartement ? : ${property.flat}"),
          Text("Maison ? : ${property.house}"),
          Text("Prix : ${property.price} €"),
          Text("Nombre de chambres: ${property.nbSquareMeters} m²"),
        ],
      ),
    );
  }
}

/*
final bool toSell;
  final bool toRent;
  final bool house;
  final bool flat;
  final int nbSquareMeters;
  final int nbRooms;
  final int price;
 */