import 'package:activitytwo/main.dart';
import 'package:activitytwo/providers/endroits_utilisateurs.dart';
import 'package:activitytwo/vue/ajout_endroit.dart';
import 'package:activitytwo/widgets/endroits_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EndroitInterface extends ConsumerWidget {
  const EndroitInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //generate a listener of the provider
    final endroitsutilisateur = ref.watch(endroitsprovider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Places'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: EndroitList(endroits: endroitsutilisateur),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AjoutEndroit()),
          );
        },
        child: Icon(CupertinoIcons.add, color: Colors.black),
      ),
    );
  }
}
