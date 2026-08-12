import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  
runApp (
  const MyApp()
);

}
 
 class MyApp extends StatefulWidget {
  const MyApp ({super.key});

  @override
  State<MyApp> createState() =>_MyAppState();
}

class _MyAppState extends State<MyApp > {
 int leftImageNum = 1;
 int rightImageNUm = 2;
 
 void change () {
  leftImageNum = Random().nextInt(8) + 1 ;
  rightImageNUm = Random().nextInt(8) + 1 ;
 }
  @override 
  Widget build(BuildContext context) {
    return  MaterialApp(
    home: Scaffold(
     backgroundColor: Colors.indigo,
     appBar: AppBar(
      title: Text(
        'Tataboq',
        style: TextStyle(
          color: Colors.white,
        ),
        ),
      backgroundColor: Colors.indigo[800],
     ),
     body: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          leftImageNum == rightImageNUm 
          ? 'Congratulations !!'
          : 'Try Agin ',
          style: TextStyle(
            fontSize: 43.0,
            color: Colors.white
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () { 
                  setState(() {
                    change();
                  });
                  } ,
                   child: Image.asset('images/image-$leftImageNum.png'),
                   ),
              ),
               Expanded(
                child: TextButton(
                  onPressed:() { 
                  setState(() {
                    change();
                  });
                  }, 
                  child: Image.asset('images/image-$rightImageNUm.png'),
                  ),
               ),
            ],
          ),
        ),
      ],
     ),
    ),
  );

}
  }



 