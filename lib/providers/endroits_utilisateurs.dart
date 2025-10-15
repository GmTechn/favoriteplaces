import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:activitytwo/modele/endroit.dart';
import 'package:flutter_riverpod/legacy.dart';

class EndroitsUtilisateurs extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateurs() : super(const []);

  ///Function ajoutendroit pour ajouter a new place
  ///to the list of existing places

  void ajoutendroit(String name) {
    //method qui ajoute le nom d'un nouvel endroit
    //added to the list
    final NouveauEndroit = Endroit(nom: name);

    ///concat the new to the previously
    ///stored list of places
    state = [NouveauEndroit, ...state];
  }
}

///provider to provide the list of
///favorites places added
///it's defined globally so it can be
///accessed anywhere (on any page) in the app

final endroitsprovider =
    StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>>(
      (ref) => EndroitsUtilisateurs(),
    );
