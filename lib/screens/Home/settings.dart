import 'package:brew_crew/Services/constTextdecoration.dart';
import 'package:brew_crew/Services/database.dart';
import 'package:brew_crew/Services/loading.dart';
import 'package:brew_crew/models/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:brew_crew/Services/constInputDecoration.dart';
import 'package:provider/provider.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {

  final _formKey = GlobalKey<FormState>();
  List<String> sugars = ['0', '1', '2', '3', '4'];


  String? newName;
  String? newSugars;
  int? newStrength;

  @override
  Widget build(BuildContext context) {

    CostumUser? user = Provider.of<CostumUser?>(context);

    return StreamBuilder<DocumentSnapshot>(
      stream: DatabaseCollection(uid: user?.uid).docSnapshot,
      builder: (context, asyncSnapshot) {
        if(asyncSnapshot.hasData) {
          final docsnap = asyncSnapshot.data!;
          final data = docsnap.data() as Map<String, dynamic>?;

          return Form(
            key: _formKey,
            child: Column(
              children: [

                Text("Update your brew settings",
                  style: constTextDecoration,
                ),

                SizedBox(height: 30.0,),

                //textfield
                TextFormField(
                  initialValue: data?['name'],
                  validator: (val) => val!.isEmpty ? "Please enter a name" : null,
                  decoration: constInputDecoration,
                  onChanged: (val) {
                    setState(() {
                      newName = val;
                    });
                  },
                ),

                SizedBox(height: 30.0,),

                //dropdown
                DropdownButtonFormField(
                  decoration: constInputDecoration,
                  value: newSugars ?? data?['sugars'],
                  items: sugars.map((sugar){
                    return DropdownMenuItem(
                      value: sugar,
                      child: Text("$sugar sugars"),
                    );
                  }).toList(),

                  onChanged: (val){
                    setState(() {
                      newSugars = val as String?;
                    });
                  },
                ),

                SizedBox(height: 30.0,),

                //slider
                Slider(
                  min: 100,
                  max: 900,
                  divisions: 8,
                  activeColor: Colors.brown[newStrength ?? data?['strength']],
                  inactiveColor: Colors.brown[newStrength ?? data?['strength']],
                  value: (newStrength ?? 100).toDouble() ,
                  onChanged: (val){
                    setState(() {
                      newStrength = val.round() ;
                    });
                  },
                ),

                SizedBox(height: 30.0,),

                //button

                ElevatedButton(
                  onPressed: () async {
                    if(_formKey.currentState!.validate()) {
                      DatabaseCollection db = DatabaseCollection(uid: user?.uid);
                      await db.updateUserData(
                          newName ?? data?['name'],
                          newSugars ?? data?['sugars'],
                          newStrength ?? data?['strength']
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    "Update",
                    style: constTextDecoration,
                  ),
                ),


              ],
            ),
          );
        } else {
          return Loading();
        }
      }
    );
  }
}
