import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('yoooo'),
        backgroundColor: Colors.redAccent,
      ),
      body: Text(
        'Welcome to the App',
        maxLines: 2,
        style: TextStyle(
          fontSize: 70,
          color: Colors.redAccent,
          overflow: TextOverflow.ellipsis,
          decoration: TextDecoration.underline,
          decorationColor: Colors.black,
          fontFamily: 'myFont',
          wordSpacing: 10,
          shadows: [
            Shadow(
              color: Colors.black,
              blurRadius: 5,
              offset: Offset(0, 0)
            )
          ]
          // fontWeight: FontWeight.w900,
          // fontStyle: FontStyle.italic,
          // letterSpacing: 9.0,
          // height: 3.0,
        ),),
    );
  }
}