import 'package:favorite_places/providers/user_places.dart';
import 'package:favorite_places/screens/add%20_place.dart';
import 'package:flutter/material.dart';
import 'package:favorite_places/widgets/places_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlacesScreen extends ConsumerWidget {
  const PlacesScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final userPlaces= ref.watch(userPlacesNotifier);
    return 
    Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Places',
          style: TextStyle(color: const Color.fromARGB(255, 243, 242, 242)),
        ),
        backgroundColor: const Color.fromARGB(221, 0, 0, 0),
        actions: [
          Hero(
            tag: 1,
            child: IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>AddPlaceScreen()));
              },
              icon: Icon(
                Icons.add,
                color: Colors.amberAccent,
              ),
            ),
          )
        ],
      ),

      
      body: PlacesList(places:userPlaces),






    );
  }
}
