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
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors
            .transparent, //if not transparent, defaults to white, covering above containers background gradient colors
        key: _scaffoldKey,
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.onPrimary,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4),
            child: Container(color: Color.fromARGB(255, 114, 114, 114), height: (2)),
          ),
          centerTitle: true,
          title: Text(
            widget.title,
            style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
          ),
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
            padding: EdgeInsets.only(top: 22, left: 10),
            children: [
              ListTile(
                title: const Text(
                  'Settings',
                  style: TextStyle(fontSize: 46, fontWeight: FontWeight.bold),
                ),
              ),
              Divider(
                color: const Color.fromARGB(255, 114, 114, 114),
                height: 0,
                thickness: 1.7,
                indent: 20,
                endIndent: 20,
              ),


              SizedBox(height: 40),

              ListTile(
                title: const Text(
                  'Notifications',
                  style: TextStyle(fontSize: 43, fontWeight: FontWeight.bold),
                ),
                onTap: () {},
              ),
              Divider(
                color: const Color.fromARGB(255, 114, 114, 114),
                height: 0,
                thickness: 1.7,
                indent: 20,
                endIndent: 80,
              ),
              Title(color: Colors.black, child: Text('notifications preference settings here', style: TextStyle(fontSize: 20))),

              SizedBox(height: 40),

              ListTile(
                title: const Text(
                  'Appearance',
                  style: TextStyle(fontSize: 43, fontWeight: FontWeight.bold),
                ),
                onTap: () {},
              ),
              Divider(
                color: const Color.fromARGB(255, 114, 114, 114),
                height: 0,
                thickness: 1.7,
                indent: 15,
                endIndent: 80,
              ),
              Title(color: Colors.black, child: Text('Light mode dark mode preference settings here', style: TextStyle(fontSize: 20))),
              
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
                padding: EdgeInsets.only(top: 20, left: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Cube Freeplay',
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.w500,
                      //fontStyle: ,
                      //color: ,
                      //decoration: ,
                    ),
                  ),
                ),
              ),

              Divider(
                color: const Color.fromARGB(255, 114, 114, 114),
                thickness: 1.7,
                indent: 75,
                endIndent: 75,
              ),

              SizedBox(height: 20),

              //2x2 Cube Free play button
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.65,
                child: ElevatedButton(
                  onPressed: null,
                  child: const Text('2x2 Cube', style: TextStyle(fontSize: 35)),
                ),
              ),

              SizedBox(height: 45),

              //2x2 Cube tutorial title
              Container(
                padding: EdgeInsets.only(top: 20, left: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Cube Tutorials',
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.w500,
                      //fontStyle: ,
                      //color: ,
                      //decoration: ,
                    ),
                  ),
                ),
              ),

              Divider(
                color: const Color.fromARGB(255, 114, 114, 114),
                thickness: 1.7,
                indent: 75,
                endIndent: 75,
              ),

              SizedBox(height: 20),

              //2x2 Cube Tutorial button
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.65,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('2x2 Cube', style: TextStyle(fontSize: 35)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
