import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepOrange,
          title: Text('Home'),
          centerTitle: true,
        ),
        body: Text("Hello World"),
      ),
    )
  );
}