import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rently_app/ForgotPassword.dart';
import 'package:rently_app/HomeScreen.dart';
import 'package:rently_app/Homepage.dart';
import 'package:rently_app/SignUp.dart';
import 'package:rently_app/UiHelper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rently_app/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class LoginPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  get userdata => null;

  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      UiHelper.CustomAlertBox(context, "Enter required fields");
      return;
    }

    try {
      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      DocumentSnapshot snap = await FirebaseFirestore.instance
          .collection("user data")
          .doc(user.uid)
          .get();

      if (!snap.exists) {
        UiHelper.CustomAlertBox(context, "User data not found");
        return;
      }

      String role = snap['role'].toString().toLowerCase();
      bool isSeller = role == "seller";

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Homescreen(isSellerMode: isSeller),
        ),
      );

    } on FirebaseAuthException catch (e) {
      print("ERROR CODE: ${e.code}");
      print("ERROR MESSAGE: ${e.message}");
      UiHelper.CustomAlertBox(context, e.message ?? "Login failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(fontSize: 25, color: Colors.black54),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          UiHelper.CustomTextField(emailcontroller, "Email", Icons.mail, false),

          UiHelper.CustomTextField(
            passwordcontroller,
            "Password",
            Icons.password,
            true,
          ),
          SizedBox(height: 5),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ForgotPassword()),
                  );
                },
                child: Text("Forgot Password", style: TextStyle(fontSize: 20)),
              ),
            ],
          ),

          SizedBox(height: 20),

          UiHelper.CustomButton(() {
            login(
              emailcontroller.text.trim(),
              passwordcontroller.text.trim(),

            );
          }, "Login"),

          SizedBox(height: 50),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already Have an Account ?", style: TextStyle(fontSize: 25)),

              SizedBox(width: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    child: Text("Signup", style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
