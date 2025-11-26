import 'package:flutter/material.dart';
import 'package:flutter_application_1/login.dart';
// import 'package:flutter_application_1/mainOption.dart';

void main(List<String> args) {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // La pantalla inicial es ahora el login
      home: const LoginPage(),
      // home: Scaffold(
      //   body: Menuoption(),
      // ),
    );
  }
}