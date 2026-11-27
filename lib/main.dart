import 'package:flutter/widget_previews.dart';
import 'package:flutter/material.dart';
import 'block.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My First App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First Flutter App'),
          backgroundColor: const Color.fromARGB(255, 6, 39, 66),
          foregroundColor: Colors.white,
        ),
   
body: Center(
  child: Block(
    name: 'Lionel Messi',
    image: 'assets/football.png',
    age: 39,
    club: 'Inter Miami',
    goals: 850,
    assists: 380,
  ),
),

        ),
    );
  }
}
@Preview(name: 'how are you Flutter')
Widget helloFlutterPreview() {
  return const Scaffold(
    backgroundColor: Color.fromARGB(255, 64, 94, 109),
    body: Align(
      alignment: Alignment.topLeft,

      child: Text(
        'hello flutter ',
        style: TextStyle(fontSize: 28),
      ),
    ),
  );
}
