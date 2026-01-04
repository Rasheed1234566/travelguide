import 'package:flutter/material.dart';
import 'item.dart';
import 'login.dart';
import 'welcome.dart';
import 'logout.dart'; // IMPORT LOGOUT PAGE
import 'globals.dart' as globals;

class HomePage extends StatefulWidget {
  final String? username;
  const HomePage({super.key, this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = "All";

  final List<Map> destinations = [
    {"name": "Byblos Castle", "category": "Historic", "rate": 4.9, "image": "assets/jbeil.jpg", "address": "Jbeil, Lebanon", "desc": "One of the oldest cities in the world, featuring a Crusader castle and ancient port."},
    {"name": "Jeita Grotto", "category": "Nature", "rate": 4.8, "image": "assets/jeita.jpg", "address": "Nahr al-Kalb", "desc": "Stunning interconnected limestone caves, a natural wonder of Lebanon."},
    {"name": "Baalbek Temples", "category": "Historic", "rate": 4.9, "image": "assets/baalbek.jpg", "address": "Beqaa Valley", "desc": "Home to some of the largest and best-preserved Roman temple ruins in the world."},
    {"name": "Cedars of God", "category": "Nature", "rate": 4.7, "image": "assets/cedars.jpg", "address": "Bcharre, North Lebanon", "desc": "A majestic forest of ancient Lebanon Cedar trees, a symbol of national heritage."},
    {"name": "Raouche Rocks", "category": "Coastal", "rate": 4.6, "image": "assets/raouche.jpg", "address": "Beirut Corniche", "desc": "Iconic natural offshore rock formations located off the coast of Raouche."},
    {"name": "Beiteddine Palace", "category": "Historic", "rate": 4.5, "image": "assets/beiteddine.jpg", "address": "Chouf District", "desc": "A 19th-century palace showcasing grand Lebanese architecture and mosaics."},
    {"name": "Qadisha Valley", "category": "Nature", "rate": 4.9, "image": "assets/qadisha.jpg", "address": "North Lebanon", "desc": "A deep gorge that has housed Christian monastic communities for centuries."},
    {"name": "Sidon Sea Castle", "category": "Historic", "rate": 4.4, "image": "assets/sidon.jpg", "address": "Sidon, South Lebanon", "desc": "A fortress built by the Crusaders in the 13th century on a small island."},
    {"name": "Batroun Old Souks", "category": "Coastal", "rate": 4.7, "image": "assets/batroun.jpg", "address": "Batroun", "desc": "Charming coastal town famous for its Phoenician wall and lemonade."},
    {"name": "Baatara Gorge", "category": "Nature", "rate": 4.8, "image": "assets/baatara.jpg", "address": "Tannourine", "desc": "A breathtaking waterfall that drops into a three-tiered limestone cave."},
    {"name": "Tyre Ruins", "category": "Historic", "rate": 4.8, "image": "assets/tyre.jpg", "address": "Tyre, South Lebanon", "desc": "Ancient Roman Hippodrome and pristine beaches in one of the world's oldest cities."},
    {"name": "Harissa", "category": "Historic", "rate": 4.8, "image": "assets/harissa.jpg", "address": "Jounieh", "desc": "The shrine of Our Lady of Lebanon, offering a panoramic view of the Jounieh bay."},
    {"name": "Moussa Castle", "category": "Historic", "rate": 4.3, "image": "assets/moussa.jpg", "address": "Chouf Mountains", "desc": "A unique castle built single-handedly by one man over 60 years."},
    {"name": "Anjar Ruins", "category": "Historic", "rate": 4.4, "image": "assets/anjar.jpg", "address": "Bekaa Valley", "desc": "Ruins of a fortified city from the Umayyad period, a UNESCO World Heritage site."},
    {"name": "Saint Gilles Citadel", "category": "Historic", "rate": 4.5, "image": "assets/tripoli.jpg", "address": "Tripoli, Lebanon", "desc": "A massive Crusader fortress overlooking the historic city of Tripoli."},
  ];

  @override
  Widget build(BuildContext context) {
    var filtered = destinations
        .where((d) => selectedCategory == "All" || d["category"] == selectedCategory)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const WelcomePage()),
                  (route) => false,
            );
          },
        ),
        title: const Text("EXPLORE LEBANON",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Colors.white)),
        backgroundColor: Colors.cyan[900],
        centerTitle: true,
        elevation: 0,
        // ADDED PROFILE ICON HERE
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined, color: Colors.white, size: 28),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const LogoutPage()));
            },
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // UPDATED TO SHOW USERNAME
                Text("Welcome Back, ${globals.currentUserName}!", style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                const Text("Where to next?",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF263238))),
              ],
            ),
          ),
          // ... rest of your code remains the same
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: ["All", "Historic", "Nature", "Coastal"].map((cat) {
                bool isSelected = selectedCategory == cat;
                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = cat),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.cyan[800] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    alignment: Alignment.center,
                    child: Text(cat,
                        style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final d = filtered[index];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ItemPage(destination: d))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 25),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 10))
                      ],
                    ),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                              child: Image.asset(d["image"], height: 200, width: double.infinity, fit: BoxFit.cover),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(d["name"], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                  Text(d["address"], style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                                ],
                              ),
                              const Icon(Icons.arrow_forward_ios, color: Colors.cyan, size: 18),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}