library travel_guide.globals;

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

// --- API CONFIG ---
const String apiURL = "http://travelguide.myartsonline.com/api.php";

// --- GLOBAL STATE ---
String currentUserName = "";
bool isLoggedIn = false;

// 1. SIGNUP
Future<bool> saveUser(String name, String pass, String phone) async {
  try {
    final response = await http.post(
      Uri.parse(apiURL),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "type": "signup",
        "username": name,
        "email": name,
        "password": pass,
        "phone": phone
      }),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return data['status'] == 'success';
    }
  } catch (e) { print("Signup Error: $e"); }
  return false;
}

// 2. LOGIN
Future<bool> verifyLogin(String username, String password) async {
  try {
    final response = await http.post(
      Uri.parse(apiURL),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "type": "login",
        "username": username,
        "password": password,
      }),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      if (data['status'] == 'success') {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('currentUserName', username);
        isLoggedIn = true;
        currentUserName = username;
        return true;
      }
    }
  } catch (e) { print("Login Error: $e"); }
  return false;
}

// 3. BOOKING
Future<bool> bookTour(Map<String, dynamic> data) async {
  try {
    final response = await http.post(
      Uri.parse(apiURL),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "type": "booking",
        "user_name": currentUserName,
        "destination": data['destination_name'],
        "date": data['date'],
        "travelers": data['travelers'],
        "phone": data['phone'],
      }),
    );
    if (response.statusCode == 200) {
      var res = jsonDecode(response.body);
      return res['status'] == 'success';
    }
  } catch (e) { print("Booking Error: $e"); }
  return false;
}

// 4. LOAD SESSION
Future<void> loadData() async {
  final prefs = await SharedPreferences.getInstance();
  isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  currentUserName = prefs.getString('currentUserName') ?? "";
}

// 5. LOGOUT (Updated)
Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  isLoggedIn = false;
  currentUserName = "";
  print("User Logged Out. Local storage cleared.");
}