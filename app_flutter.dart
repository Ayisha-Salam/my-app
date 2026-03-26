import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Color textColor = Colors.black;

  void changeColor() {
    setState(() {
      textColor = Colors.red;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hello World',
                style: TextStyle(
                  color: textColor,
                  fontSize: 30,
                ),
              ),
              ElevatedButton(
                onPressed: changeColor,
                child: Text('Click Me'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}