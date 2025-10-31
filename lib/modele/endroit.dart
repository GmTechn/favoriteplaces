import 'package:uuid/uuid.dart';

class Endroit {
  //create a constant instance of the uuid class
  static const uuid = Uuid();

  //generating a constructor that'll give
  //random id's to each instance created
  Endroit({required this.nom}) : id = uuid.v4();

  //here are the attributes of 
  //the oject
  //imagepath to be added later
  final String id;
  final String nom;
}
