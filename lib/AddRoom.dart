import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';
import 'package:hive/hive.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddRoom extends StatefulWidget {
  final Map<String, dynamic>? roomData;
  final Function? onRoomAdded;

  AddRoom({this.roomData, this.onRoomAdded});
  @override
  State<AddRoom> createState() => _AddRoomState();
}

class _AddRoomState extends State<AddRoom> {

  Uint8List? _imageBytes; // for web

  //File? _image;  // for mobile and ios

  final ImagePicker _picker = ImagePicker();

  TextEditingController owner_namecontroller = TextEditingController();
  TextEditingController pricecontroller = TextEditingController();
  TextEditingController sizecontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController mobile_numbercontroller = TextEditingController();
  TextEditingController ratingcontroller = TextEditingController();


  @override
  void initState() {
    super.initState();

    if (widget.roomData != null) {
      owner_namecontroller.text = widget.roomData!["owner_name"];
      pricecontroller.text = widget.roomData!["price"];
      sizecontroller.text = widget.roomData!["type"];
      addresscontroller.text = widget.roomData!["address"];
      mobile_numbercontroller.text = widget.roomData!["mobile_number"];
      ratingcontroller.text = widget.roomData!["rating"].toString();
      _imageBytes = widget.roomData!["image"];
    }
  }
  // 📸 Pick Imagefor web
  Future<void> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });
    }
  }



/*
    // 📸 Pick Image for mobile and ios
    Future<void> pickImage() async {
      final XFile? pickedFile =
      await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
  }
  */




  Widget textField(
    TextEditingController controller,
    String hint, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }

  void saveroom() {
    if (mobile_numbercontroller.text.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Enter valid mobile number")),
      );
      return;
    }

    var box = Hive.box('roomsBox');
    var user = FirebaseAuth.instance.currentUser;

    Map<String, dynamic> newRoom = {
      "ownerId": user!.uid,
      "owner_name": owner_namecontroller.text,
      "type": sizecontroller.text,
      "price": pricecontroller.text,
      "address": addresscontroller.text,
      "mobile_number": mobile_numbercontroller.text,
      "rating": double.tryParse(ratingcontroller.text) ?? 0.0,
      "image": _imageBytes ?? "assets/images/room1.png",
    };

    if (widget.roomData == null) {
      box.add(newRoom);
    } else {
      box.add(newRoom); // safer simple
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Room")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),

            // 🖼 Image Preview
            _imageBytes != null
                ? Image.memory(     // Image.file  for mobile
                    _imageBytes!,
                    height: 150,
                    width: 320,
                    fit: BoxFit.cover,
                  )
                : Icon(Icons.image, size: 100),

            ElevatedButton(onPressed: pickImage, child: Text("Select Image")),

            textField(owner_namecontroller, "Owner Name"),
            textField(pricecontroller, "Price", isNumber: true),
            textField(sizecontroller, "Room Size"),
            textField(addresscontroller, "Address"),
            textField(mobile_numbercontroller, "Mobile Number", isNumber: true),
            textField(ratingcontroller, "Rating out of 10", isNumber: true),
            SizedBox(height: 20),

            ElevatedButton(onPressed: saveroom, child: Text("Add Room")),
          ],
        ),
      ),
    );
  }
}
