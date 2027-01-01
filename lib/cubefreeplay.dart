import 'package:flutter/material.dart';
import 'main.dart';
import 'home_page.dart';

class CubeFreePlay extends StatefulWidget {
  const CubeFreePlay({super.key, required this.title});

  final String title;

  

  @override
  State<CubeFreePlay> createState() => _CubeFreePlayState();
}

class _CubeFreePlayState extends State<CubeFreePlay> {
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