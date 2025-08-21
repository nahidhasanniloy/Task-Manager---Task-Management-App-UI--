
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toduapp1/view/screens/splash_screen/splash_screen.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // এখানে status bar এর color change করলাম
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.blue,
      statusBarIconBrightness: Brightness.light, // icon white হবে
    ));


    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: " Todo App",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashScreen(), //  SplashScreen
    );
  }
}
