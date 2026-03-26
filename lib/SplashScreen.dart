import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rently_app/LoginPage.dart';
import 'package:rently_app/main.dart';

class Splashscreen extends StatefulWidget {

  @override
  State<StatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<Splashscreen> {
  @override
  void initState(){
    super.initState();

    Timer(Duration(seconds: 2),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    });
  }
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {

            double size = constraints.maxWidth > 600 ? 300 : constraints.maxWidth * 0.6;

            return SizedBox(
              width: size,
              height: size,
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
              ),
            );
          },
        ),
      ),
    );
  }
}