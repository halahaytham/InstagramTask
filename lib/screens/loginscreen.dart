import 'package:flutter/material.dart';
import 'package:instagramuitask/const/colors.dart';
import 'package:instagramuitask/const/png.dart';
import 'package:instagramuitask/screens/homescreen.dart';
import 'package:instagramuitask/screens/screenbar.dart';
import 'package:instagramuitask/screens/signuppage.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: h * 0.1),
                Image.asset(
                  PNGs.instaicon,
                  width: w * 0.6,
                  height: h * 0.08,
                ),
                SizedBox(height: h * 0.04),
                TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: COLORs.grey2,
                    hintText: "Phone number, username, or email",
                  ),
                ),
                SizedBox(height: h * 0.02),
                TextField(
                  controller: password,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor:COLORs.grey2,
                    hintText: "Password",
                  ),
                ),
                SizedBox(height: h * 0.02),
                InkWell(
                  onTap: () {
                    debugPrint("logintofb");
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Screenbar()),
                    );
                  },
                  child: Container(
                    width: w * 0.9,
                    height: h * 0.05,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.blue,
                    ),
                    child: const Center(
                      child: Text(
                        "Log in",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),
                const Text(
                  "Forgot password?",
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: h * 0.04),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(color: COLORs.grey2),
                    ),
                    TextButton(
                      onPressed: () {
                        debugPrint("signup");
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const Signuppage()),
                        );
                      },
                      child: const Text(
                        "Sign up",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}