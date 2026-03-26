import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:rently_app/LoginPage.dart';
import 'package:rently_app/SplashScreen.dart';

class Homepage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    int _counter = 0;
    void _incrementcounter() {
      setState(() {
        _counter++;
      });
    }

    LogOut() async {
      FirebaseAuth.instance.signOut().then((value) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        leading: Row(
          children: [

            IconButton(icon: Icon(Icons.search), onPressed: () {}),
          ],
        ),

        title: const Text("Rently", style: TextStyle(fontSize: 25)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              LogOut();
            },
            child: Text('sign out'),
          ),
        ],
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("you have pushed the button this many time"),

          Text('$_counter', style: Theme.of(context).textTheme.headlineMedium),

          FloatingActionButton(
            onPressed: LogOut,
            tooltip: 'Increment',
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
