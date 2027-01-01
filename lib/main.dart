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
        fontFamily: 'Dongle',
        elevatedButtonTheme: ElevatedButtonThemeData(
          
          style:ButtonStyle(
            backgroundColor: WidgetStateProperty.all<Color>(const Color.fromARGB(255, 230, 177, 255)),
            foregroundColor: WidgetStateProperty.all<Color>(Color.fromARGB(255, 0, 0, 0)),
          )     
        ),
        //Centrilised App colors to pull from
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 39, 176, 62),
          onSurface: const Color.fromARGB(255, 0, 0, 0),
          primary: Color.fromARGB(255, 165, 252, 252),  //primary is used within linear gradient
          onPrimary: const Color.fromARGB(255, 144, 255, 255), //This is assigned to title background
          secondary: Color.fromARGB(255, 201, 253, 167), //secondary is used within linear gradient
          
           // can find all different colorScheme options here: https://api.flutter.dev/flutter/material/ColorScheme-class.html
          
        ),
      ),
      home: const HomePage(title: "Cube Simulator"),
    );
  }
}
