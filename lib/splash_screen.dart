import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app/main.dart';
import 'package:to_do_app/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState(){
    super.initState();

    Timer(Duration(seconds: 3), (){

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
        return TodoHomePage();
      })
      );

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blueGrey,
        child: Center(
          child: Text('To-Do App', style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold,
          color: Colors.white),
          ),
        ),
      ),
    );
  }
}

