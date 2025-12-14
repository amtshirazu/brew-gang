import 'package:brew_crew/models/user.dart';
import 'package:brew_crew/screens/Authentication/authenticate.dart';
import 'package:brew_crew/screens/Authentication/sign_in.dart';
import 'package:brew_crew/screens/Home/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
    
    class Wrapper extends StatelessWidget {
      const Wrapper({super.key});

      @override
      Widget build(BuildContext context) {

        final userState = Provider.of<CostumUser?>(context);
        print(userState);

       /*return Authenticate();*/

        // return either home or authenticate
        if(userState == null){
          return Authenticate();
        } else {
           return Home();
        }

      }

    }