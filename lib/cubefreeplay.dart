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
      appBar: AppBar(
        title: const Text('Cube Simulator')));
  }
}
