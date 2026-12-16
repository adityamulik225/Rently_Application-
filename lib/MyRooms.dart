import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:typed_data';
import 'AddRoom.dart';
import 'HomeScreen.dart';

class MyRooms extends StatefulWidget {
  @override
  State<MyRooms> createState() => _MyRoomsState();
}

class _MyRoomsState extends State<MyRooms> {
  List<Map<String, dynamic>> myRooms = [];

  @override
  void initState() {
    super.initState();
    loadRooms();
  }

  void loadRooms() {
    var box = Hive.box('roomsBox');
    var user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    setState(() {
      myRooms = box.values
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .where((room) => room["ownerId"] == user.uid)
          .toList();
    });
  }

  void deleteRoom(int index) {
    var box = Hive.box('roomsBox');
    var user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    var allRooms = box.values
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();

    var userRooms = allRooms
        .where((room) => room["ownerId"] == user.uid)
        .toList();

    var roomToDelete = userRooms[index];

    int realIndex = allRooms.indexOf(roomToDelete);

    if (realIndex != -1) {
      box.deleteAt(index);
    }

    loadRooms();
  }

  Widget buildImage(dynamic image) {
    if (image is Uint8List) {
      return Image.memory(image, width: 60, height: 60, fit: BoxFit.cover);
    }

    if (image.toString().startsWith("assets")) {
      return Image.asset(image, width: 60, height: 60, fit: BoxFit.cover);
    }

    return Icon(Icons.image, size: 50);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Rooms"),
        backgroundColor: Colors.blueAccent,
      ),

      body: myRooms.isEmpty
          ? Center(child: Text("No Rooms Added"))
          : ListView.builder(
        itemCount: myRooms.length,
        itemBuilder: (context, index) {
          var room = myRooms[index];

          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: buildImage(room["image"]),

              title: Text(room["type"] ?? ""),
              subtitle: Text("₹${room["price"]}"),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddRoom(roomData: room),
                        ),
                      );
                      loadRooms();
                    },
                  ),

                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteRoom(index);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}