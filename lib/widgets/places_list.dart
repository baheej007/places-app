import 'package:favorite_places/screens/places_detail.dart';
import 'package:flutter/material.dart';

import 'package:favorite_places/models/place.dart';

class PlacesList extends StatelessWidget {
  const PlacesList({super.key, required this.places});

  final List<Place> places;

  @override
  Widget build(BuildContext context) {
    if (places.isEmpty) {
      return Center(
        child: Text(
          'No placed here Yet',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
      );
    }

    return Padding(
      padding: EdgeInsetsGeometry.all(10),
      child: ListView.builder(
          itemCount: places.length,
          itemBuilder: (ctx, index) => Padding(
                padding: const EdgeInsets.all(1.0),
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.black),
                  child: ListTile(
                    minTileHeight: 10,
                    title: Center(
                      child: Text(
                        places[index].title,
                        style: TextStyle(
                            fontSize: 20,
                            color: const Color.fromARGB(255, 255, 255, 255)),
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (ctx) => PlacesDetailScreen(place: places[index])));
                    },
                  ),
                ),
              )),
    );
  }
}
