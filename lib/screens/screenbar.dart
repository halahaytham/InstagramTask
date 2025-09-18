import 'package:flutter/material.dart';
import 'package:instagramuitask/const/colors.dart';
import 'package:instagramuitask/const/png.dart';
import 'package:instagramuitask/screens/homescreen.dart';
import 'package:instagramuitask/screens/profilescreen.dart';

class Screenbar extends StatefulWidget {
  const Screenbar({super.key});

  @override
  State<Screenbar> createState() => _ScreenbarState();
}

class _ScreenbarState extends State<Screenbar> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    Homescreen(),
    Center(child: Text("Search Screen")),
    Center(child: Text("Add Screen")),
    Center(child: Text("Likes Screen")),
    Profilescreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: " "),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: " "),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: " ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: " ",
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 12,
              backgroundImage: AssetImage(PNGs.pic1),
            ),
            label: " ",
          ),
        ],
      ),
    );
  }
}
