import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'dart:typed_data';

import 'package:rently_app/AddRoom.dart';
import 'package:rently_app/MyRooms.dart';
import 'package:rently_app/AccountScreen.dart';
import 'package:rently_app/FavoritesScreen.dart';

class Homescreen extends StatefulWidget {
  final bool isSellerMode;

  const Homescreen({super.key, this.isSellerMode = false});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int _selectedIndex = 0;
  List<Map<String, dynamic>> rooms = [];

  @override
  void initState() {
    super.initState();
    loadRooms();
  }

  void loadRooms() {
    var box = Hive.box('roomsBox');

    setState(() {
      rooms = box.values
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    });
  }

  Widget buildImage(dynamic image) {
    if (image == null) {
      return const Icon(Icons.image, size: 100);
    } else if (image is Uint8List) {
      return Image.memory(image, height: 180, fit: BoxFit.cover);
    } else if (image.toString().startsWith("assets")) {
      return Image.asset(image, height: 180, fit: BoxFit.cover);
    } else {
      return Image.network(image, height: 180, fit: BoxFit.cover);
    }
  }

  void _onItemTapped(int index) async {
    setState(() => _selectedIndex = index);

    // HOME
    if (index == 0) {
      loadRooms();
      return;
    }

    // 👤 BUYER MODE
    if (!widget.isSellerMode) {
      if (index == 1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => FavoritesScreen()),
        );
      }

      if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AccountScreen()),
        );
      }
      return;
    }

    // 👨‍💼 SELLER MODE (IMPORTANT FIXED MAPPING)
    if (widget.isSellerMode) {
      switch (index) {
        case 1:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddRoom()),
          );
          loadRooms();
          break;

        case 2:
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MyRooms()),
          );
          break;

        case 3:
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AccountScreen()),
          );
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isSellerMode ? "Seller Panel" : "Rent App"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: rooms.length,
        itemBuilder: (context, i) {
          final room = rooms[i];

          return Card(
            margin: const EdgeInsets.all(10),
            child: Column(
              children: [
                buildImage(room["image"]),

                ListTile(
                  title: Text(room["owner_name"] ?? ""),
                  subtitle: Text(room["address"] ?? ""),
                  trailing: Text(room["mobile_number"] ?? ""),
                ),
              ],
            ),
          );
        },
      ),

      // 🔥 IMPORTANT FIX: dynamic bottom nav items
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // 🔥 IMPORTANT
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: widget.isSellerMode
            ? const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add Room"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "My Rooms"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ]
            : const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
    );
  }
}