import 'package:activitytwo/modele/endroit.dart';
import 'package:activitytwo/vue/endroit_detail.dart';
import 'package:flutter/material.dart';

class EndroitList extends StatelessWidget {
  final List<Endroit> endroits;

  EndroitList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: endroits.isEmpty
                ? Center(child: Text('You have no favrite place saved!'))
                : ListView.builder(
                    itemCount: endroits.length,

                    itemBuilder: (context, index) {
                      final favoriteplace = endroits[index];
                      return Padding(
                        padding: EdgeInsets.all(5.0),
                        child: Card(
                          elevation: 5,
                          shadowColor: Colors.deepPurple,
                          child: ListTile(
                            contentPadding: EdgeInsets.all(10),
                            leading: CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.deepPurple.shade100,

                              //for testing pusposes to see how image will
                              //reflect , quand cette protion will be added
                              backgroundImage: AssetImage(
                                'assets/images/default.jpg',
                              ),
                            ),
                            title: Text(
                              favoriteplace.nom,
                              style: TextStyle(
                                color: const Color.fromARGB(255, 51, 13, 116),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      EndroitDetail(endroit: favoriteplace),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
