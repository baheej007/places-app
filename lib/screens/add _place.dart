import 'package:favorite_places/providers/user_places.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() {
    return _AddPlaceState();
  }
}

class _AddPlaceState extends ConsumerState<AddPlaceScreen> {
  final _titleController = TextEditingController();

  void _savePlace(){
   final enteredText=_titleController.text;
   
   if (enteredText.isEmpty){
     return;
   }
   ref.read(userPlacesNotifier.notifier).addPlace(enteredText); 
   
   Navigator.of(context).pop();

  }
  
  





  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         leading: BackButton(
    color: Colors.white, 
  ),
        title: Text(
          'Add New Place',
          style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        
        
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              
              
              TextField(
                decoration: InputDecoration(
                  label: Text('Title'),
                ),
                controller: _titleController,
              ),
              SizedBox(
                height: 45,
              ),
              
              
              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                Hero(
                  tag: 1,
                  child: ElevatedButton.icon(
                    onPressed: _savePlace,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                        foregroundColor:
                            const Color.fromARGB(244, 255, 255, 255)),
                            label:Text('Save'),
                            icon :Icon(Icons.save)
                  ),
                )
              ])




              
            ],
          ),
        ),
      ),
    );
  }
}
