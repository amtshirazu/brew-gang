import 'package:brew_crew/screens/Authentication/register.dart';
import 'package:brew_crew/screens/Authentication/sign_in.dart';
import 'package:flutter/material.dart';

class Authenticate extends StatefulWidget {
  const Authenticate({super.key});

  @override
  State<Authenticate> createState() => _AuthState();
}

class _AuthState extends State<Authenticate> {

  bool displayState = true;

  void authState(){
    setState(() {
      displayState = !displayState;
    });
  }

  @override
  Widget build(BuildContext context) {

    if(displayState){
      return SignIn(authState: authState);
    } else {
      return Register(authState: authState);
    }
  }
}
