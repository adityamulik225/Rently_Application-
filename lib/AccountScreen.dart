import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      DocumentSnapshot snapshot =
      await FirebaseFirestore.instance.collection("user data").doc(uid).get();

      if (snapshot.exists && snapshot.data()!=null) {
        setState(() {
          userData = snapshot.data() as Map<String, dynamic>;
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Account"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),

      body: isLoading
          ? Center(child: CircularProgressIndicator())

          : userData == null
          ? Center(child: Text("No user data found"))

          : Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // 👤 Icon
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),

            SizedBox(height: 10),

            Text(
              userData!["name"] ?? "",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            Text(
              userData!["email"] ?? "",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 30),

            // 📌 Details Card
            Card(
              child: ListTile(
                leading: Icon(Icons.phone),
                title: Text("Mobile"),
                subtitle: Text(userData!["mobile"] ?? ""),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.home),
                title: Text("Address"),
                subtitle: Text(userData!["address"] ?? ""),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.badge),
                title: Text("Role"),
                subtitle: Text(userData!["role"] ?? ""),
              ),
            ),

            Card(
              child: ListTile(
                leading: Icon(Icons.email),
                title: Text("Email"),
                subtitle: Text(userData!["email"] ?? ""),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, "/login");
              },
              icon: Icon(Icons.logout),
              label: Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}