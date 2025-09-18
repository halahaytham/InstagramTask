import 'package:flutter/material.dart';
import 'package:instagramuitask/const/colors.dart';
import 'package:instagramuitask/const/png.dart';
import 'package:instagramuitask/screens/loginscreen.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  final TextEditingController email = TextEditingController();
  final TextEditingController fullname = TextEditingController();
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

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
                SizedBox(height: h * 0.05),
                Image.asset(PNGs.instaicon, width: w * 0.6, height: h * 0.06),
                SizedBox(height: h * 0.02),
                const Text(
                  "Sign up to see photos and videos from your friends.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFA9A9A9),
                  ),
                ),
                SizedBox(height: h * 0.03),
                InkWell(
                  onTap: () {

                    debugPrint("fblogin");
                  },
                  child: Container(
                    width: w * 0.9,
                    height: h * 0.05,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.blue,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(PNGs.fbicon, width: 20, height: 20),
                        SizedBox(width: 10),
                        const Text(
                          "Log in with Facebook",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("OR", style: TextStyle(color: Colors.grey)),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                SizedBox(height: h * 0.02),
                TextField(
                  controller: email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    filled: true,
                    fillColor: COLORs.buttongrey,
                    hintText: "Mobile Number or Email",
                  ),
                ),
                SizedBox(height: h * 0.02),
                TextField(
                  controller: fullname,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    filled: true,
                    fillColor: COLORs.buttongrey,
                    hintText: "Full Name",
                  ),
                ),
                SizedBox(height: h * 0.02),
                TextField(
                  controller: username,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    filled: true,
                    fillColor: COLORs.buttongrey,
                    hintText: "Username",
                  ),
                ),
                SizedBox(height: h * 0.02),
                TextField(
                  controller: password,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    filled: true,
                    fillColor: COLORs.buttongrey,
                    hintText: "Password",
                  ),
                ),
                SizedBox(height: h * 0.02),
                const Text(
                  "People who use our service may have uploaded your contact information to Instagram. Learn More",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: COLORs.darkgrey, fontSize: 12),
                ),
                SizedBox(height: h * 0.02),
                InkWell(
                  onTap: () {
                    debugPrint("newsignup");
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
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.05),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Have an account?",
                      style: TextStyle(color: COLORs.darkgrey, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Loginscreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Log in",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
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