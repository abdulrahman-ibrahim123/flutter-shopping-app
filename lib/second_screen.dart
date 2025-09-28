import 'package:flutter/material.dart';
import 'package:flutter_course2/navbar%20pages/home.dart';
import 'package:flutter_course2/navbar%20pages/profile.dart';
import 'package:flutter_course2/navbar%20pages/settings.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  int selectedIndex = 0;
  List<Widget> pages =[
    Home(),
    Profile(),
    Settings(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Container(
        color: Colors.white,
        width: 300,
        child: ListView(
          children: [
            SizedBox(
              height: 100,
            ),
            ListTile(
              leading: Icon(
                  Icons.circle
              ),
              title: Text(
                  "Contact us"
              ),
              subtitle: Text(
                  "Contact info "
              ),
              trailing: Icon(
                  Icons.contact_mail
              ),
            ),
            ListTile(
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              leading: Icon(
                  Icons.circle
              ),
              title: Text(
                  "Log out "
              ),
              // subtitle: Text(
              //     "Contact info "
              // ),
              trailing: Icon(
                  Icons.logout
              ),
            )
          ],
        ),
      ),
      appBar: AppBar(
        title:
        Text(
            "My app"
        ),
        actions: [
          IconButton(
              onPressed:(){
                print('Hallo');},
              icon: Icon(Icons.search)
          )
        ],
        backgroundColor: Colors.teal,
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        items: [
          BottomNavigationBarItem(label: "Home" ,icon: Icon(Icons.home)),
          BottomNavigationBarItem(label: "Profile" ,icon: Icon(Icons.person)),
          BottomNavigationBarItem(label: "Settings" ,icon: Icon(Icons.settings))
        ],
      ) ,
      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed:
              (){}
      ),
    );
  }
  onItemTapped(int index){
    selectedIndex =index;
    setState(() {

    });
  }
}
