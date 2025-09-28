import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // صورة البروفايل
            SizedBox(height: 20),
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/profile 2.jpg"), // غيرها حسب صورتك
            ),

            // الاسم
            SizedBox(height: 10),
            Text(
              "Ahmed Zaki",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            // Bio
            SizedBox(height: 5),
            Text(
              "Mobile Developer | Flutter Enthusiast",
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),

            // إحصائيات
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat("Followers", "1.2K"),
                _buildStat("Following", "300"),
                _buildStat("Posts", "75"),
              ],
            ),

            // زرار
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: Text("Edit Profile"),
            ),

            Divider(height: 40),

            // بوستات/محتوى
            Column(
              children: List.generate(
                5,
                    (index) => Card(
                  margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  child: ListTile(
                    leading: Icon(Icons.image),
                    title: Text("Post ${index + 1}"),
                    subtitle: Text("This is the description of post ${index + 1}"),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String title, String value) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        SizedBox(height: 5),
        Text(title),
      ],
    );
  }
}

