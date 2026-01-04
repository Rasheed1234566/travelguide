import 'package:flutter/material.dart';
import 'reservation_page.dart';
import 'login.dart';
import 'globals.dart' as globals;

class ItemPage extends StatefulWidget {
  final Map destination;
  const ItemPage({super.key, required this.destination});

  @override
  State<ItemPage> createState() => _ItemPageState(); // Fixed class name error
}

class _ItemPageState extends State<ItemPage> {
  @override
  Widget build(BuildContext context) {
    const accentColor = Colors.cyan;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300, pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(widget.destination["image"], fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.destination["name"], style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  Text(widget.destination["category"], style: const TextStyle(color: accentColor, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  const SizedBox(height: 20),
                  Row(children: [
                    const Icon(Icons.location_on, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(widget.destination["address"]),
                  ]),
                  const Divider(height: 40),
                  const Text("About this place", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(widget.destination["desc"], style: const TextStyle(fontSize: 16, height: 1.6)),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan[800],
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      if (globals.isLoggedIn) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ReservationPage(destinationName: widget.destination["name"])));
                      } else {
                        _showLoginAlert(context);
                      }
                    },
                    child: const Text("BOOK A TOUR", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLoginAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Login Required"),
        content: const Text("Please sign in to book a tour."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(onPressed: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()));
          }, child: const Text("Login")),
        ],
      ),
    );
  }
}