import 'dart:io';

import 'package:activitytwo/widgets/%20image_prise.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:activitytwo/providers/endroits_utilisateurs.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  //creating a controller for the place name
  TextEditingController _nomController = TextEditingController();

  //file
  File? _imageSelectionnee;

  //method to add a new favorite place
  //quand le user click sur le boutton d'ajout

  void _enregistreendroit() {
    final nomSaisi = _nomController.text;

    if (nomSaisi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.deepPurple.shade300,
          content: Text('Please enter a favorite place in the textfield.'),
        ),
      );
      return;
    }

    //method to call the provider
    //to access les informations qu'il contient
    ref.read(endroitsprovider.notifier).ajoutendroit(nomSaisi);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add your favorite places'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: TextField(
              cursorColor: Colors.black,
              controller: _nomController,
              decoration: InputDecoration(
                hint: Text('Enter favorite place'),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.black, width: .5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colors.deepPurple.shade300,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.red, width: .5),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          //widget to display picture
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepPurple, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ImagePrise(
                onphotoselectionne: (File? image) {
                  _imageSelectionnee = image;
                },
              ),
            ),
          ),

          SizedBox(height: 40),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple.shade300,
              shadowColor: Colors.deepPurpleAccent,
              elevation: 5,
            ),

            onPressed: _enregistreendroit,
            label: Text(
              'Add a new place',
              style: TextStyle(color: Colors.white),
            ),
            icon: Icon(CupertinoIcons.add, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
