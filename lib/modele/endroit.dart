import 'package:uuid/uuid.dart';

class Endroit {
  //create a constant instance of the uuid class
  static const uuid = Uuid();
  Endroit({required this.nom}) : id = uuid.v4();

  final String id;
  final String nom;
}
