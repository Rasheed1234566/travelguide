import 'package:flutter/material.dart';
import 'login.dart';
import 'globals.dart' as globals;

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  // Use strings to hold the live data
  String username = '';
  String password = '';
  String phone = '';
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const Text(
              "Join the Adventure",
              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Create an account to start your journey",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 40),

            // Username Input
            _buildInput("Username", Icons.person, (val) {
              username = val;
            }),
            const SizedBox(height: 20),

            // Phone Input
            _buildInput("Phone Number", Icons.phone, (val) {
              phone = val;
            }),
            const SizedBox(height: 20),

            // Password Input
            _buildInput("Password", Icons.lock, (val) {
              password = val;
            }, isPass: true),

            const SizedBox(height: 40),

            // SIGN UP BUTTON
            isLoading
                ? const CircularProgressIndicator(color: Colors.cyan)
                : ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan[700],
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
              ),
              onPressed: () async {
                // 1. Basic Validation
                if (username.isEmpty || password.isEmpty || phone.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill in all fields"))
                  );
                  return;
                }

                setState(() => isLoading = true);

                // 2. Call the Global saveUser function
                bool success = await globals.saveUser(username, password, phone);

                setState(() => isLoading = false);

                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          backgroundColor: Colors.green,
                          content: Text("Account Created! Please Login.")
                      )
                  );
                  // Go to Login Page
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage())
                  );
                } else {
                  // If this triggers, check your VS Code Debug Console for the Server Response
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          backgroundColor: Colors.red,
                          content: Text("Registration Failed. Username might be taken or Server is down.")
                      )
                  );
                }
              },
              child: const Text(
                  "SIGN UP",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
              ),
            ),

            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Already have an account? Login", style: TextStyle(color: Colors.cyan)),
            )
          ],
        ),
      ),
    );
  }

  // Updated helper widget using onChanged instead of onSaved
  Widget _buildInput(String label, IconData icon, Function(String) onChange, {bool isPass = false}) {
    return TextFormField(
      obscureText: isPass,
      style: const TextStyle(color: Colors.white),
      onChanged: onChange, // Updates the variable every time you type a letter
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.cyan),
        enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.white24),
            borderRadius: BorderRadius.circular(10)
        ),
        focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.cyan),
            borderRadius: BorderRadius.circular(10)
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
      ),
    );
  }
}