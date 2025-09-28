import 'package:flutter/material.dart';

class AnimationScreen extends StatefulWidget {
  const AnimationScreen({super.key});

  @override
  State<AnimationScreen> createState() => _AnimationScreenState();
}

class _AnimationScreenState extends State<AnimationScreen> {
  bool isINitDesign = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar() ,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              width: 100,
                height: isINitDesign ? 100 : 300,
                color: isINitDesign ? Colors.red : Colors.green,
                duration: Duration(seconds: 2
                )),
            SizedBox(
              height: 10,
            ),
            TextButton(
                onPressed: (){
                setState(() {
                  isINitDesign = !isINitDesign;
                }
                );
                },
                child: Text("start"))
          ],
        ),
      ),
    );
  }
}
