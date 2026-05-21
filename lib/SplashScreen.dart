
import 'dart:async';                              // ✅ Fix for Timer error
import 'package:flutter/material.dart';
import 'package:notes/prac.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3),
        (){
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => NotesHomePage(),
       ));

        }

    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          color: Colors.yellowAccent,
          child: Center(
            child: Text('Notes',
              style: TextStyle(fontWeight: FontWeight.w700,
                  fontSize: 30,
                  color: Colors.black),
            ),
          )
      ),

    );
  }
}
