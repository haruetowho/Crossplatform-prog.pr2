import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _text = "Привіт, Флаттер!!"; // початковий текст
  String _imagePath = 'assets/flutter_logo.png'; // шлях до зображення

  //зміна тексту
  void _changeText() {
    setState(() {
      _text = "Ти натиснув на кнопку!";
    });
  }

  //зміна зображення
  void _changeImage() {
    setState(() {
      _imagePath = _imagePath == 'assets/flutter_logo.png'
          ? 'assets/flutter_logo2.png'
          : 'assets/flutter_logo.png';
    });
  } 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Приклад Flutter Widgets',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter Widgets'),
          backgroundColor: Colors.blueAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // текст
                Text(
                  _text,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),

                // кнопка для зміни тексту
                ElevatedButton(
                  onPressed: _changeText,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding:
                        EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    'Змінити текст',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                SizedBox(height: 10),

                // кнопка для зміни зображення
                ElevatedButton(
                  onPressed: _changeImage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 216, 194, 71),
                    padding:
                        EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    'Змінити зображення',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                SizedBox(height: 30),

                // зображення
                Image.asset(
                  _imagePath,
                  width: 150,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
