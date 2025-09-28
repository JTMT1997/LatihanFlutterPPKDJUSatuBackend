import 'dart:async';

import 'package:flutter/material.dart';
import 'package:manajemen_kuangan/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
void initState(){
  super.initState();
  Timer(const Duration(seconds: 3), (){
    Navigator.pushReplacement(context, 
    MaterialPageRoute(builder: (context) => const MyHomePage()),
    );
  });
}

 Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo_ppkdjakut.png",width: 120, height: 120,),
            const SizedBox(height: 30,),

            const Text("Management Keuangan",
            style: TextStyle(
              color: Colors.white,fontSize: 28, fontWeight: FontWeight.bold
            )
            ),
                        SizedBox(height: 20,),
            const CircularProgressIndicator(
              color: Colors.lightBlue,
            ),

          ],
        ),
      ),
    );
  }
}