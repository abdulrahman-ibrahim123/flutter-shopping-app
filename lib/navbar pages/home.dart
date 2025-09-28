import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isINitDesign = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar() ,
      body:SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          child: Row(
            children: [
              Container(
                width: 200.0,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image(
                      image: NetworkImage(
                          'https://m.media-amazon.com/images/I/81BKUlbLXvL._UF1000,1000_QL80_.jpg'
                      ),
                      height: 200.0,
                      width: 200.0,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      color: Colors.black.withOpacity(.7),
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: 10.0,
                      ),
                      // padding: EdgeInsetsDirectional.only(
                      //   bottom: 10.0,
                      //   top: 10.0
                      // ),
                      child: Text(
                        'Spider Man',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                width: 200.0,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image(
                      image: AssetImage(
                          'assets/flower2.jpeg'
                      ),
                      height: 200.0,
                      width: 200.0,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      color: Colors.black.withOpacity(.7),
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: 10.0,
                      ),
                      // padding: EdgeInsetsDirectional.only(
                      //   bottom: 10.0,
                      //   top: 10.0
                      // ),
                      child: Text(
                        'Flower',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                width: 200.0,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Image(
                      image: AssetImage(
                          'assets/flower.webp'
                      ),
                      height: 200.0,
                      width: 200.0,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      color: Colors.black.withOpacity(.7),
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        vertical: 10.0,
                      ),
                      // padding: EdgeInsetsDirectional.only(
                      //   bottom: 10.0,
                      //   top: 10.0
                      // ),
                      child: Text(
                        'flowers',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.0,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),

      )

    );
      // Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       InkWell(
      //         onTap: (){
      //           setState(() {
      //             isINitDesign = !isINitDesign;
      //           });
      //         },
      //         child: AnimatedContainer(
      //             width: isINitDesign ? 300 : 100,
      //             height:  100 ,
      //             decoration: BoxDecoration(
      //                 color: isINitDesign ? Colors.red : Colors.green,
      //               borderRadius: BorderRadius.circular(20),
      //             ),
      //             duration: Duration(milliseconds: 500),
      //           child: Center(
      //             child: Text(
      //               style:TextStyle(
      //                 color: Colors.white,
      //                 fontSize: 30.0,
      //               ),
      //                 "Click Here"
      //             ),
      //           ),
      //         ),
      //       ),
      //       SizedBox(
      //         height: 10,
      //       ),
      //       // TextButton(
      //       //     onPressed: (){
      //       //       setState(() {
      //       //         isINitDesign = !isINitDesign;
      //       //       }
      //       //       );
      //       //     },
      //       //     child: Text("start"))
      //     ],
      //   ),
      // ),
    //   Scaffold(
    //   body: GridView.builder(
    //        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    //          crossAxisCount: 3,
    //   ),
    //      itemCount: 30,
    //      itemBuilder: (BuildContext context, int index) {
    //   return Padding(
    //     padding: const EdgeInsets.all(8.0),
    //     child: Container(
    //       width: 20,
    //       height: 20,
    //       color: Colors.grey,
    //     ),
    //   );
    //   },
    //   ),
    // );
    //   Container(
    //   child: Center(child: Text("Home")),
    //
    // );
  }
}
