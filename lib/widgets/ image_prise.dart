import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onphotoselectionne});

  final void Function(File? image) onphotoselectionne;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  //generating a file that would keep
  //the photo path
  File? _photoselectionne;

  //take a pic method
  Future<void> _prendrePhoto() async {
    //picker instance
    final imagePicker = ImagePicker();

    //source of picking image

    final photoprise = await imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 500,
    );

    //if photo is not picked or null
    //send a scaffoldmessage of error

    if (photoprise == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.deepPurple.shade300,
          content: Text('Unable to pick image'),
        ),
      );
      return;
    }

    //transfert the photopath to a file
    setState(() {
      _photoselectionne = File(photoprise.path);
    });

    //transfer the saved image
    widget.onphotoselectionne(_photoselectionne!);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _photoselectionne == null
          ? TextButton.icon(
              onPressed: _prendrePhoto,
              icon: const Icon(CupertinoIcons.camera_fill, size: 28),
              label: const Text('Take a picture'),
            )
          : GestureDetector(
              onTap: _prendrePhoto,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                child: Image.file(
                  _photoselectionne!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
    );
  }
}
