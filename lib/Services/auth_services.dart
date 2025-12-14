import 'package:brew_crew/Services/database.dart';
import 'package:brew_crew/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices{
  final FirebaseAuth _auth = FirebaseAuth.instance;


  // listening to changes in user presence
   Stream<CostumUser?> get currentUserState{
     return _auth.authStateChanges().map(_costumUser);
   }

  // creating a custom user
  CostumUser? _costumUser(User? user){

    if(user != null){
      CostumUser costumUser = CostumUser(uid: user.uid);
      return costumUser;
    }
    else {
      return null;
    }
  }

  // sign in anonymously
  Future signAnon () async {
    try {
      UserCredential result = await _auth.signInAnonymously();
      User? user = result.user; 
      
      if(user != null){
        print("Signed in anonymously and successfully");
        return _costumUser(user);
      }
    } catch (e) {
      print(e.toString());
      return null ;
    }
  }

  // register with email and password
  Future registerEmailAndPassword (String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      User? user = result.user;

      await DatabaseCollection(uid: user!.uid).updateUserData('Sonbae', '0', 100);

      return _costumUser(user);

        } catch (e) {
      print(e.toString());
      return null ;
    }
  }

  // sign in with email and password
  Future signInEmailAndPassword (String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(email: email, password: password);
      User? user = result.user;

      if(user != null){
        return _costumUser(user);
      }
    } catch (e) {
      print(e.toString());
      return null ;
    }
  }

  // Signing Out
  Future signOut () async {
    try {
      return await _auth.signOut();
    } catch (e) {
      print(e.toString());
      return null ;
    }
  }

}