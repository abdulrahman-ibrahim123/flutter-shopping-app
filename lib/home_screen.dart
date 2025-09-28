import 'package:flutter/material.dart';
import 'package:flutter_course2/second_screen.dart';

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;
//
//   void _incrementCounter() {
//     setState(() {
//
//       _counter++;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(" FIRST APP"),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required String title});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool hiddenPassword = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  String email = "" ;
  String password = "" ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Container(
        color: Colors.white,
        width: 300,
      ),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
            'first app ',
          style:TextStyle(
            //fontFamily: 'EpundaSlab',
            color: Colors.black,
                fontSize: 25.0
          ),
        ),
        // actions: [
        //   IconButton(
        //       onPressed:(){
        //       print('ldldl');},
        //       icon: Icon(Icons.search)
        //   )
        // ],
      ),
       body:  Form(
         key: _formkey,
         child: SingleChildScrollView(
           child: Column(
             children: [
               SizedBox(
                 height: 20,
               ),
             Image(
               width:200 ,
                 height:200 ,
                 image: AssetImage(
                     "assets/profile 1.jpg"
                 )),
             //   Image.asset(
             //     "assets/profile 1.jpg"
             // ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: TextFormField(
                   // onChanged: (value){
                   //   email = value;
                   // },
                   controller: emailController,
                   validator: (value){
                     if(value != null && value!.length < 6){
                       return 'Email must contain 6 character' ;
                     }
                   },
                   decoration: InputDecoration(
                     labelText:"Email"
                   ),
                 ),
               ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: TextFormField(
                   // onChanged: (value){
                   //   password = value;
                   // },
                   controller: passController,
                   obscureText: hiddenPassword,
                   validator: (value){
                     if(value != null && value!.length < 6){
                       return 'Password must contain 6 number' ;
                     }
                   },
                   decoration: InputDecoration(
                     labelText: "Password",
                     suffixIcon: IconButton(
                         onPressed: (){
                           togglePassword();
                         },
                         icon: Icon(hiddenPassword? Icons.visibility :
                         Icons.visibility_off)),
                   ),
                 ),
               ),
           ElevatedButton(
               onPressed: (){
                 debugPrint(emailController.text);
                 debugPrint(passController.text);
                 if(_formkey.currentState!.validate()){
                   Navigator.push(context,
                       MaterialPageRoute(
                           builder: (context) => const SecondScreen()
                       ));
                   myDialog();
                 }
                 // else{
                 //   SnackBar snackBar =SnackBar(
                 //     content: Text("Enter a vaild data"),
                 //     duration: Duration(seconds: 2),
                 //     action: SnackBarAction(label: "ok",
                 //         onPressed: (){}),
                 //   );
                 //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
                 //
                 //   myDialog();
                 // }
               },
               child: Text("Login"))
           ]),
         ),
       ),
    //    GridView.builder(
    //      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    //        crossAxisCount: 3,
    // ),
    //    itemCount: 30,
    //    itemBuilder: (BuildContext context, int index) {
    // return Padding(
    //   padding: const EdgeInsets.all(8.0),
    //   child: Container(
    //     width: 20,
    //     height: 20,
    //     color: Colors.grey,
    //
    //   ),
    // );
    // },
    // ),
    // ListView.builder(
       //     itemCount: 20,
       //     itemBuilder: (context , index){
       //       return Center(
       //         child: Text(
       //           "hallo $index",
       //           style: TextStyle(
       //             color: Colors.blue,
       //             fontSize:50.0
       //           ),
       //         ),
       //       );
       //     }),
       //ListView(
      //   children: [
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //     Center(
      //       child: Text(
      //         "Hallo",
      //         style: TextStyle(
      //           color: Colors.blue,
      //           fontSize: 50.0,
      //         ),
      //       ),
      //     ),
      //
      //   //Image.asset("assets/images.png")
      //   //   Image.network(
      //   //       "https://picsum.photos/200"
      //   //
      //   //   ),
      //
      // ],),
      // Column(
      //   children: [
      //     Text(
      //         '1',
      //        style: TextStyle(
      //          fontSize: 30.0,
      //          color: Colors.black
      //        ),
      //     ),
      //     Text(
      //         '2',
      //       style: TextStyle(
      //         fontSize: 30.0,
      //         color: Colors.amber
      //       ),
      //     ),
      //     Text(
      //         '3',
      //       style: TextStyle(
      //         fontSize: 30.0,
      //         color: Colors.green
      //       ),
      //     ),
      //
      //   ],
      // ),

      // floatingActionButton: FloatingActionButton(
      //   child: Icon(Icons.add),
      //     onPressed:
      //         (){}
      // ),
      // // bottomNavigationBar:Container(
      // //   height: 70,
      // //   color: Colors.teal,
      // // ) ,
    );

  }
  togglePassword(){
    hiddenPassword =!hiddenPassword;
    setState(() {

    });
  }
  //alertDialog
  Future<void> myDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('my first app'),
          content:Text("welcome to app"),
          // const SingleChildScrollView(
          //   child: ListBody(
          //     children: <Widget>[
          //       Text('This is a demo alert dialog.'),
          //       Text('Would you like to approve of this message?'),
          //     ],
          //   ),
          // ),
          actions: <Widget>[
            TextButton(
              child: const Text('Thanks!'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

}

