import 'package:brew_crew/Services/auth_services.dart';
import 'package:brew_crew/Services/database.dart';
import 'package:brew_crew/screens/Authentication/sign_in.dart';
import 'package:brew_crew/screens/Home/settings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'brew_list.dart';

class Home extends StatelessWidget {

  final AuthServices _auth = AuthServices();

  @override
  Widget build(BuildContext context) {

    return  StreamProvider<QuerySnapshot?>.value(
      value: DatabaseCollection().brews,
      initialData: null,
      child: Scaffold(
          backgroundColor: Colors.brown[100],
          appBar: AppBar(
            backgroundColor: Colors.brown[400],
            elevation: 0.0,
            title: Text("Brew Gang"),

            actions: [
              TextButton.icon(
                  onPressed: () async {
                    await _auth.signOut();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.brown[900],
                  ),
                  icon: Icon(Icons.person),
                  label: Text("Logout")
              ),

              SizedBox( width: 20.0,)


            ],
          ),

        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("lib/assets/coffee_bg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: BrewList()),

      ),
    );
  }
}

