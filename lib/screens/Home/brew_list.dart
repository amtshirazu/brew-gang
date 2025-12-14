import 'package:brew_crew/Services/constTextdecoration.dart';
import 'package:brew_crew/screens/Home/settings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class BrewList extends StatefulWidget {
  const BrewList({super.key});

  @override
  State<BrewList> createState() => _BrewListState();
}

class _BrewListState extends State<BrewList> {
  @override
  Widget build(BuildContext context) {

    void costumBottomSheet() {
      showModalBottomSheet(
          context: context,
          builder: (context) {
            return Container(
              width: double.infinity,
              height: 450,
              color: Colors.grey[300],
              padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 60.0),
              child: Setting(),
            );
          }
      );
    }

    final brews = Provider.of<QuerySnapshot?>(context);

    if (brews == null) {
      return Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      itemCount: brews.size,
      itemBuilder: (context, index) {

      var data = brews.docs[index].data() as Map<String, dynamic>;

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            color: Colors.blueGrey[200],
            margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
            child: ListTile(
              onTap: () {
                costumBottomSheet();
              },
              contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
              leading: CircleAvatar(
                backgroundImage: AssetImage("lib/assets/coffee_icon.png"),
                backgroundColor: Colors.brown[data['strength']],
                radius: 30.0,
              ),
              title: Text(data['name'] ?? "no name",
                style: constTextDecoration,
              ),
              subtitle: Text("Takes ${data['sugars'] ?? "0" }  sugar(s)",
                style: constTextDecoration,
              ),
            ),
          ),
        );

      }
    );
  }
}
