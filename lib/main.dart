import 'package:flutter/material.dart';

import 'views/login.dart';


void main() {

  runApp(
    const CalepinApp(),
  );

}



class CalepinApp extends StatelessWidget {

  const CalepinApp({
    super.key
  });



  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: "Calepin",

      theme: ThemeData(

        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),

      ),


      home: const Login(),

    );

  }

}