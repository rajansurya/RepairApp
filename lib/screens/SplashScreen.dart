


import 'dart:async';

import 'package:flutter/material.dart';

import 'ChangePassword.dart';
import 'DashboardScreen.dart';
import 'EmailLogin.dart';
import 'LoginScreen.dart';
import 'VerifyOtp.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>{
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.blue,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/landing_page.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: null,
      ),

    );
  }
}


