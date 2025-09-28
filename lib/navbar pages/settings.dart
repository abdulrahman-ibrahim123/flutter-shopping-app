import 'package:flutter/material.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ListView(
      children: [
        // صورة واسم المستخدم
        UserAccountsDrawerHeader(
          accountName: Text("Ahmed Zaki"),
          accountEmail: Text("ahmed@example.com"),
          currentAccountPicture: CircleAvatar(
            backgroundImage: AssetImage("assets/profile 2.jpg"), // صورتك
          ),
        ),

        // اختيارات
        ListTile(
          leading: Icon(Icons.person),
          title: Text("Account"),
          subtitle: Text("Privacy, security, change number"),
          onTap: () {},
        ),

        ListTile(
          leading: Icon(Icons.notifications),
          title: Text("Notifications"),
          subtitle: Text("Message, group & call tones"),
          onTap: () {},
        ),

        ListTile(
          leading: Icon(Icons.language),
          title: Text("Language"),
          subtitle: Text("Change app language"),
          onTap: () {},
        ),

        ListTile(
          leading: Icon(Icons.lock),
          title: Text("Privacy"),
          subtitle: Text("Password, fingerprint, face lock"),
          onTap: () {},
        ),

        ListTile(
          leading: Icon(Icons.help),
          title: Text("Help"),
          subtitle: Text("Help center, contact us, privacy policy"),
          onTap: () {},
        ),

        Divider(),

        // تسجيل الخروج
        ListTile(
          leading: Icon(Icons.logout, color: Colors.red),
          title: Text("Logout", style: TextStyle(color: Colors.red)),
          onTap: () {
            // هنا تحط كود تسجيل الخروج
          },
        ),
      ],
    ),
    );
  }
}

