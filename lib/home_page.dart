import 'package:flutter/material.dart';
import 'main.dart';
import 'cubefreeplay.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const appTitle = 'Cube Simulator';

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: appTitle,
      home: HomePage(title: appTitle),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.title),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                _scaffoldKey.currentState!.openEndDrawer();
              },
            ),
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Settings'),
            ),
            ListTile(title: const Text('settings 1'), onTap: () {}),
            ListTile(title: const Text('settings 2'), onTap: () {}),
          ],
        ),
      ),
      //Settings button took like 2-3 hours.
      //Used these videos (and multiple forums, but these were the biggest helps):
      //https://www.youtube.com/watch?v=WOvj84xq_fc&list=LL
      //https://www.youtube.com/watch?v=VObIUc5MeBY

      body: Center(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'hello world title',
                  style: TextStyle(
                    fontSize: 24,
                    //fontStyle: ,
                    //color: ,
                    //decoration: ,
                  ),
                ),
              ),
            ),

            //TO DO, add thin line between title and buttons (for style/seperation)
            //TO DO, add actual color to everything, and add proper style to buttons

            TextButton(
              style: TextButton.styleFrom(
                textStyle: const TextStyle(fontSize: 20),
              ),
              onPressed: null,
              child: const Text('hello world'),
            ),
            const SizedBox(height: 20),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: const TextStyle(fontSize: 20),
              ),
              onPressed: null,
              child: const Text('hello other world'),
            ),
          ],
        ),
      ),
    );
  }
}
