import 'package:flutter/material.dart';
import 'package:favorite_places/models/place.dart';

class PlacesDetailScreen extends StatelessWidget {
  const PlacesDetailScreen({super.key,required this.place});
  

  final Place place;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: const Color.fromARGB(246, 255, 255, 255),),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        
        title: Text(
          'Place Details',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 255, 255, 255)),
        ),
      ),


    body: Center(child: Text(place.title),),











    );
  }
}
