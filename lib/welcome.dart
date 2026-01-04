import 'package:flutter/material.dart';
import 'home.dart';
import 'login.dart';
import 'signup.dart';
import 'globals.dart' as globals;

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/travel_bg.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black.withOpacity(0.3), Colors.black.withOpacity(0.85)],
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.explore, color: Colors.cyanAccent, size: 80),
                    const SizedBox(height: 20),
                    const Text(
                      "EXPLORE",
                      style: TextStyle(fontSize: 42, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 8),
                    ),
                    const Text(
                      "LEBANON TRAVEL GUIDE",
                      style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 4, fontWeight: FontWeight.w300),
                    ),
                    const SizedBox(height: 80),
                    _buildCompactButton(context, "SIGN IN", Colors.cyan.shade700, () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()));
                    }),
                    const SizedBox(height: 15),
                    _buildCompactButton(context, "CREATE ACCOUNT", Colors.white24, () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpPage()));
                    }),
                    const SizedBox(height: 30),
                    TextButton(
                      onPressed: () {
                        globals.isLoggedIn = false;
                        // This clears the stack and moves to home
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
                      },
                      child: const Text("GUEST ACCESS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactButton(BuildContext context, String text, Color color, VoidCallback onTap) {
    return SizedBox(
      width: 220, height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: onTap,
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
      ),
    );
  }
}