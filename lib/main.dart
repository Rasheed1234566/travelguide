import 'package:flutter/material.dart';
import 'welcome.dart';
import 'home.dart';
import 'globals.dart' as globals;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await globals.loadData(); // Load session from memory
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // If session exists, go to Home, else go to Welcome
      home: globals.isLoggedIn
          ? HomePage(username: globals.currentUserName)
          : const WelcomePage(),
    );
  }
}