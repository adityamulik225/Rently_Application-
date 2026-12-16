import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'HomeScreen.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() {
    var box = Hive.box('favoritesBox');

    setState(() {
      favorites = box.values.toList();
    });
  }

  void removeFavorite(int index) {
    var box = Hive.box('favoritesBox');
    box.deleteAt(index);
    loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorites")),

      body: favorites.isEmpty
          ? Center(child: Text("No Favorites"))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          var room = favorites[index];

          return Card(
            child: ListTile(
              title: Text(room["type"]),
              subtitle: Text("₹${room["price"]}"),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => removeFavorite(index),
              ),
            ),
          );
        },
      ),
    );
  }
}