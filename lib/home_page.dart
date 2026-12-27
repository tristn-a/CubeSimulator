import 'package:flutter/material.dart';
import 'main.dart';
import 'cubefreeplay.dart';

class HomePage extends StatefulWidget { 
  const HomePage({super.key, required this.title});
  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".
  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cube Simulator')),
      body: Center(
        child: ElevatedButton(
          child: const Text('2x2 Cube'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => CubeFreePlay(),
              ),
            );
          }
        ),
      ),
    );
  }
}

// both the above class and below class were created using https://docs.flutter.dev/cookbook/navigation/navigation-basics
// Uses a push and pop method, cutting out unnecessary code for where buttons take you.
// also created a cubefreeplay.dart with the intent of thats where the code takes you.
// with an idea of cubefreeplay playing what holds all the UI for users when they enter an cubes free play mode.

class CubeFreePlay extends StatelessWidget {
  const CubeFreePlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('2x2 Freeplay')),
      body: Center(
        child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
        }, 
        child: const Text('Main Menu'))
      )
    );
  }
}
