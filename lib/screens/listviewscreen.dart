import 'package:flutter/material.dart';
import 'package:instagramuitask/const/colors.dart';
import 'package:instagramuitask/model/usermodel.dart';

class Listviewscreen extends StatefulWidget {
  const Listviewscreen({super.key});

  @override
  State<Listviewscreen> createState() => _ListviewscreenState();
}

class _ListviewscreenState extends State<Listviewscreen> {
  List<UserModel> Users = [
    UserModel(
      username: "johnnyy",
      message: "hello!!",
      imgurl: "assets/images/img_3.png",
    ),
    UserModel(
      username: "lisa.j",
      message: "yeah lol",
      imgurl: "assets/images/img_5.png",
    ),
    UserModel(
      username: "joshua",
      message: "seen",
      imgurl: "assets/images/img_4.png",
    ),
    UserModel(
      username: "selena",
      message: "waiting",
      imgurl: "assets/images/img_4.png",
    ),
    UserModel(
      username: "jackson",
      message: "image",
      imgurl: "assets/images/img_24.png",
    ),
    UserModel(
      username: "catspage",
      message: "cute",
      imgurl: "assets/images/img_22.png",
    ),
    UserModel(
      username: "daryin",
      message: "seen",
      imgurl: "assets/images/img_23.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "juanpagordoa",
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black,
            fontSize: 24,
          ),
        ),
        iconTheme: IconThemeData(color: Colors.black, size: 24.0),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: ListView.builder(
          itemCount: Users.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(
                      Users[index].imgurl ?? "assets/images/img.png",
                    ),
                    radius: 28,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Users[index].username ?? "-",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          Users[index].message ?? "-",
                          style: TextStyle(color: Colors.grey[600]),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.camera_alt_outlined, color: Colors.grey[700]),
                    onPressed: () {},
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}