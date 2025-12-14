import 'package:brew_crew/Services/auth_services.dart';
import 'package:brew_crew/Services/constInputDecoration.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../Services/constTextdecoration.dart';
import 'package:brew_crew/Services/loading.dart';


class SignIn extends StatefulWidget {

  final Function authState;
  const SignIn({super.key, required this.authState});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final _formValidateKey = GlobalKey<FormState>();
  final  AuthServices _auth = AuthServices();
  bool loading = false;

  String email = '';
  String password = '';
  String error = '';

  @override
  Widget build(BuildContext context) {

    return loading ? Loading() : Scaffold(
        backgroundColor: Colors.brown[100],
        appBar: AppBar(
          backgroundColor: Colors.brown[400],
          elevation: 0.0,
          title: Text("Sign in to the Brew Gang"),
          actions: [
          TextButton.icon(
              onPressed: (){
                widget.authState();
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.brown[900],
              ),
              icon: Icon(Icons.person),
              label: Text("Register")
          ),

        ],
        ),

        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
          child: Form(
              key: _formValidateKey,
              child: Column(
                children: [

                  SizedBox(height: 40.0,),

                  TextFormField(
                    decoration: constInputDecoration.copyWith(hintText: 'Email'),
                    style: constTextDecoration,
                    validator: (val) {
                      if(val == null || val.isEmpty){
                        return "Enter a valid Email";
                      } else {
                        return null;
                      }
                    },
                    onChanged: (val) {
                      setState(() {
                        email = val;
                      });
                    },
                  ),

                  SizedBox(height: 40.0,),

                  TextFormField(
                    decoration: constInputDecoration.copyWith(hintText: 'Password'),
                    style: constTextDecoration,
                    validator: (val) {
                        if(val == null || val.isEmpty){
                          return "Enter a valid password";
                        } else {
                          return null;
                        }
                    },

                    obscureText: true,
                    onChanged: (val) {
                      setState(() {
                        password = val;
                      });
                    },
                  ),

                  SizedBox(height: 40.0,),

                  ElevatedButton(
                      onPressed: () async {
                        if(_formValidateKey.currentState!.validate()){
                          setState(() {
                            loading = true;
                          });
                          dynamic result = await _auth.signInEmailAndPassword(email, password);
                          if (result == null){
                            setState(() {
                              error = "Enter a valid email and/ password";
                              loading = false;
                            });
                          }
                        } else {
                          setState(() {
                            error = "Invalid email or password";
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                        backgroundColor: Colors.pink,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Sign In",
                        style: constTextDecoration,
                      )
                  ),

                  SizedBox(height: 30.0,),

                  Text(
                    error,
                    style: constTextDecoration,
                  ),

                ],
              )
          ),
        )
    );
  }
}
