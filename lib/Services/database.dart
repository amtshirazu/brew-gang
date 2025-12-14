import 'package:cloud_firestore/cloud_firestore.dart';


class DatabaseCollection {

  final String? uid;
  DatabaseCollection({this.uid});

  final  CollectionReference brewCollection = FirebaseFirestore.instance.collection("brews");

  Future updateUserData(String name, String sugars, int strength) async {
    try {
      return await brewCollection.doc(uid).set({
        'name': name,
        'sugars': sugars,
        'strength': strength,
      });

    } catch (e) {
      print("Error saving brew data for UID: $uid -> $e");
    }
  }


  Stream<QuerySnapshot> get brews {
    return brewCollection.snapshots();
  }


  Stream<DocumentSnapshot> get docSnapshot {
    return brewCollection.doc(uid).snapshots();
  }

}

