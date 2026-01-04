import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'globals.dart' as globals;

class ReservationPage extends StatefulWidget {
  final String destinationName;
  const ReservationPage({super.key, required this.destinationName});

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  int travelers = 1;
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _nameController.text = globals.currentUserName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Your Trip"),
        backgroundColor: Colors.cyan[800],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Text("Booking: ${widget.destinationName}",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.cyan)),
            const SizedBox(height: 30),
            TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder())
            ),
            const SizedBox(height: 20),
            IntlPhoneField(
              initialCountryCode: 'LB',
              decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()),
              onChanged: (phone) {
                _phoneController.text = phone.completeNumber;
              },
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(5)),
              child: ListTile(
                title: Text("Date: ${selectedDate.year}-${selectedDate.month}-${selectedDate.day}"),
                trailing: const Icon(Icons.calendar_today, color: Colors.cyan),
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2027)
                  );
                  if (picked != null) setState(() => selectedDate = picked);
                },
              ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<int>(
              value: travelers,
              decoration: const InputDecoration(labelText: "How many travelers?", border: OutlineInputBorder()),
              items: [1, 2, 3, 4, 5, 6].map((i) => DropdownMenuItem(value: i, child: Text("$i People"))).toList(),
              onChanged: (val) => setState(() => travelers = val!),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan[800],
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
              ),
              onPressed: () async {
                if (_phoneController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter a phone number")));
                  return;
                }

                // Call the function we just added to globals.dart
                bool ok = await globals.bookTour({
                  "destination_name": widget.destinationName,
                  "phone": _phoneController.text,
                  "date": "${selectedDate.year}-${selectedDate.month}-${selectedDate.day}",
                  "travelers": travelers,
                });

                if (ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(backgroundColor: Colors.green, content: Text("Booking Saved Successfully!"))
                  );
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(backgroundColor: Colors.red, content: Text("Booking Failed. Try again."))
                  );
                }
              },
              child: const Text("CONFIRM BOOKING", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}