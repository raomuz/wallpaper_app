import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wallpaperapp/homescreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Stack(
      children: [
       Center(
         child: Material(
           elevation: 30,
           shadowColor: Colors.blueAccent,
           borderRadius: BorderRadius.all(Radius.circular(130)),
           child: Container(
             height: 250,
             width: 250,
             child: ClipRRect(borderRadius: BorderRadius.all(Radius.circular(130)),child: Image(image: AssetImage('images/wall.png'),fit: BoxFit.cover,)),
           ),
         ),
       ),
        Container(
         padding: EdgeInsets.only(top: 465),
          child: Center(
            child: RichText(
              text: const TextSpan(
                  text: '4K',
                  style: TextStyle(color: Colors.red,fontSize: 25,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),
                  children: [
                    TextSpan(
                        text: 'Wallpaper',style: TextStyle(color: Colors.black,fontSize: 25,fontStyle: FontStyle.italic,fontWeight: FontWeight.bold)
                    )
                  ]
              ),

            ),
          ),
        ),
      ],
    ),
    );
  }
}
