
import 'package:flutter/material.dart';
import 'package:instagramuitask/const/png.dart';

class Post_card extends StatelessWidget {
  const Post_card({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage:AssetImage(PNGs.pfp1)
              ),
              const SizedBox(width: 10),
              const Text(
                'karenne',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Image.asset(
          PNGs.post4,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        const Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 15),
              Icon(Icons.mode_comment_outlined),
              SizedBox(width: 15),
              Icon(Icons.send_outlined),
              Spacer(),
              Icon(Icons.bookmark_border),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'Perfect!',
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}