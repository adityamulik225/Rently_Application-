import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rently_app/LoginPage.dart';
import 'package:rently_app/UiHelper.dart';
import 'package:rently_app/main.dart';

class Signup extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _SignUpPage();
}

class _SignUpPage extends State<Signup> {
  String selectedRole = "buyer";

  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController mobilenumbercontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController rolecontroller = TextEditingController();

  /*addata(String name,String mobilenumber,String address,String role){
    if (name.isEmpty || mobilenumber.isEmpty || address.isEmpty || role.isEmpty) {
      print("Enter the required field");
      return;
    }

    FirebaseFirestore.instance.collection("user data").doc(FirebaseAuth.instance.currentUser!.uid).set({
      "name": name,
      "mobilenumber": mobilenumber,
      "address": address,
      "role": role,
    }).then((value){
      print("Data inserted");
    });
  }

  */

  Signup(String email, String password) async {

    if (email.isEmpty || password.isEmpty) {
      UiHelper.CustomAlertBox(context, "Enter the required field");
      return;
    }
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      //data save
      await FirebaseFirestore.instance
          .collection("user data")
          .doc(userCredential.user!.uid)
          .set({
        "name": namecontroller.text,
        "mobile_number": mobilenumbercontroller.text,
        "address": addresscontroller.text,
        //"role":rolecontroller.text,
        "role":selectedRole,
        "email": emailcontroller.text,
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    } catch (e) {
      UiHelper.CustomAlertBox(context, e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sign Up",
          style: TextStyle(fontSize: 25, color: Colors.black54),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            UiHelper.CustomTextField(
            namecontroller,
            "Enter full name",
            Icons.person,
            false,
          ),
          UiHelper.CustomTextField(
            emailcontroller,
            "Register Email",
            Icons.email,
            false,
          ),
          UiHelper.CustomTextField(
            passwordcontroller,
            "password",
            Icons.password,
            true,
          ),
          UiHelper.CustomTextField(
            mobilenumbercontroller,
            "Enter Whatsaap number",
            Icons.phone,
            false,
          ),
          UiHelper.CustomTextField(
            addresscontroller,
            "Enter Permenant Adress",
            Icons.home,
            false,
          ),
          SizedBox(height: 5),

          //UiHelper.CustomTextField(rolecontroller, "Enter Your role (Buyer/Seller)" , Icons.assignment,false),
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Radio(
              value: "buyer",
              groupValue: selectedRole,
              onChanged: (value) {
                setState(() {
                  selectedRole = value.toString();
                });
              },
            ),
            Text("Buyer",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

            SizedBox(width: 20),

            Radio(
              value: "seller",
              groupValue: selectedRole,
              onChanged: (value) {
                setState(() {
                  selectedRole = value.toString();
                });
              },
            ),
            Text("Seller",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
          ],
        ),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomButton(() {
              Signup(
                emailcontroller.text.toString(),
                passwordcontroller.text.toString(),
              );
              // addata(namecontroller.text.toString(), mobilenumbercontroller.text.toString(), addresscontroller.text.toString(), rolecontroller.text.toString());
            }, "signup"),
            SizedBox(height: 30),
          ],
        ),
        ],
      ),
    ),),
    );
  }
}
