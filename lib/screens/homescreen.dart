import 'package:flutter/material.dart';
import 'package:instagramuitask/const/colors.dart';
import 'package:instagramuitask/const/png.dart';
import 'package:instagramuitask/screens/listviewscreen.dart';
import 'package:instagramuitask/screens/postcard.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        toolbarHeight: 100,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2.5),
          child: Container(color: COLORs.buttongrey, height: 2.5),
        ),
        title: Image.asset(PNGs.instaicon, fit: BoxFit.cover),
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.camera_alt_outlined),
        ),
        actions: <Widget>[
          IconButton(onPressed: () {}, icon: Icon(Icons.add_card_outlined)),
          IconButton(
            onPressed: () {
              print("Dms");
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Listviewscreen()),
              );
            },
            icon: Icon(Icons.send),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 110,
              child: Column(
                children: [
                  GridView.count(
                    crossAxisCount: 5,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(0.6),
                        child: Container(
                          padding: const EdgeInsets.all(3.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                COLORs.orange,
                                COLORs.red,
                                COLORs.darkpurple,
                              ],
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: w * 0.003,
                                color: Colors.white,
                              ),
                              image: DecorationImage(
                                image: AssetImage(PNGs.pic1),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(0.6),
                        child: Container(
                          padding: const EdgeInsets.all(3.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                COLORs.orange,
                                COLORs.red,
                                COLORs.darkpurple,
                              ],
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: w * 0.003,
                                color: Colors.white,
                              ),
                              image: DecorationImage(
                                image: AssetImage(PNGs.pic2),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(0.6),
                        child: Container(
                          padding: const EdgeInsets.all(3.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                COLORs.orange,
                                COLORs.red,
                                COLORs.darkpurple,
                              ],
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: w * 0.003,
                                color: Colors.white,
                              ),
                              image: DecorationImage(
                                image: AssetImage(PNGs.pic3),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(0.6),
                        child: Container(
                          padding: const EdgeInsets.all(3.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                COLORs.orange,
                                COLORs.red,
                                COLORs.darkpurple,
                              ],
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: w * 0.003,
                                color: Colors.white,
                              ),
                              image: DecorationImage(
                                image: AssetImage(PNGs.pic4),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(0.6),
                        child: Container(
                          padding: const EdgeInsets.all(3.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                COLORs.orange,
                                COLORs.red,
                                COLORs.darkpurple,
                              ],
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: w * 0.003,
                                color: Colors.white,
                              ),
                              image: DecorationImage(
                                image: AssetImage(PNGs.pic5),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      Text("Your Story", style: TextStyle(color: COLORs.blak1)),
                      SizedBox(width: w * 0.02),
                      Text("johnnyy", style: TextStyle(color: COLORs.blak1)),
                      SizedBox(width: w * 0.02),
                      Text("joshua_i", style: TextStyle(color: COLORs.blak1)),
                      SizedBox(width: w * 0.02),
                      Text("lisa.j", style: TextStyle(color: COLORs.blak1)),
                      SizedBox(width: w * 0.02),
                      Text("kieron_d", style: TextStyle(color: COLORs.blak1)),
                    ],
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 1,
              itemBuilder: (context, index) {
                return const Post_card();
              },
            ),
          ],
        ),
      ),
    );
  }
}
