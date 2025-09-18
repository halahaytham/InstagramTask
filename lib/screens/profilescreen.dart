import 'package:flutter/material.dart';
import 'package:instagramuitask/const/colors.dart';
import 'package:instagramuitask/const/png.dart'; // Make sure these paths are correct

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  final List<String> posts = [
    PNGs.post1,
    PNGs.post2,
    PNGs.hpic3,
    PNGs.pic1,
    PNGs.hpic1,
    PNGs.hpic2,
    PNGs.hpic3,
    PNGs.post3,
    PNGs.pic1,
    PNGs.hpic1,
    PNGs.hpic2,
    PNGs.hpic3,
  ];

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                expandedHeight: 400.0,
                floating: true,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: buildProfileHeader(h, w),
                ),
                bottom: const TabBar(
                  indicatorColor: Colors.black,
                  tabs: [
                    Tab(icon: Icon(Icons.grid_on, color: Colors.black)),
                    Tab(
                      icon: Icon(Icons.video_collection, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              buildPostsGrid(),
              const Center(child: Text("Reels section")),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildProfileHeader(double h, double w) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: h * 0.06),
            Row(
              children: [
                Text(
                  "juanpagordoa",
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                    fontSize: 24,
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down),
              ],
            ),
            SizedBox(height: h * 0.03),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: w * 0.13,
                  backgroundColor: COLORs.grey3,
                  child: CircleAvatar(
                    radius: w * 0.12,
                    backgroundImage: AssetImage(PNGs.pic1),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      buildStatColumn("117", "Posts"),
                      buildStatColumn("362", "Followers"),
                      buildStatColumn("923", "Following"),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "john",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                  Text("hello"),
                ],
              ),
            ),
            SizedBox(height: h * 0.02),
            SizedBox(
              width: double.infinity,
              child: InkWell(
                onTap: () {
                  print("editprofile");
                },
                child: Container(
                  height: h * 0.04,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: COLORs.buttongrey,
                    border: Border.all(color: COLORs.grey3, width: 1.0),
                  ),
                  child: const Center(
                    child: Text(
                      "Edit Profile",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: h * 0.02),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  buildHighlightAvatar(PNGs.plushighli, isAddButton: true),
                  SizedBox(width: w * 0.02),
                  buildHighlightAvatar(PNGs.hpic1),
                  SizedBox(width: w * 0.02),
                  buildHighlightAvatar(PNGs.hpic2),
                  SizedBox(width: w * 0.02),
                  buildHighlightAvatar(PNGs.hpic3),
                  SizedBox(width: w * 0.02),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // A reusable widget for the stats columns
  Widget buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.black, fontSize: 12)),
      ],
    );
  }

  // A reusable widget for the highlight avatars
  Widget buildHighlightAvatar(String imagePath, {bool isAddButton = false}) {
    return CircleAvatar(
      radius: 33.0,
      backgroundColor: COLORs.grey3,
      child: CircleAvatar(
        radius: 30.0,
        backgroundColor: Colors.white,
        backgroundImage: isAddButton ? null : AssetImage(imagePath),
        child: isAddButton
            ? const Icon(Icons.add, size: 30, color: Colors.black)
            : null,
      ),
    );
  }
  Widget buildPostsGrid() {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2.0,
        mainAxisSpacing: 2.0,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return Image.asset(posts[index], fit: BoxFit.cover);
      },
    );
  }
}
