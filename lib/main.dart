import 'package:flutter/material.dart';
import 'home_page.dart';

void main() { //put important things in here like if theres a light mode/dark mode. 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        //Centrilised App colors to pull from
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          onPrimary: Colors.green, //This isnt assigned, colors obvious so location is obvious.
          onSurface: Colors.red, //This is assigned, not sure where the connection is, might be a default color scheme
        //textTheme: , can use google fonts url, or import fonts and put them in a fold. Remember to tell pubspec.yaml they are there.
        // can find all different colorScheme options here: https://api.flutter.dev/flutter/material/ColorScheme-class.html
        ),
      ),
      home: const HomePage(title: "Cube Simulator"),
    );
  }
}
