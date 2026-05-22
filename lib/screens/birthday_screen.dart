import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'change_name_screen.dart';

class BirthdayScreen extends StatefulWidget {
  const BirthdayScreen({super.key});

  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen> {
  String _name = "Ali Mohammed";
  int _age = 24;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('birthday_name') ?? "Ali Mohammed";
      _age = prefs.getInt('birthday_age') ?? 24;
    });
  }

  Future<void> _incrementAge() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _age++;
    });
    await prefs.setInt('birthday_age', _age);
  }

  Future<void> _decrementAge() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _age--;
    });
    await prefs.setInt('birthday_age', _age);
  }

  void _navigateToChangeName() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChangeNameScreen()),
    ).then((_) => _loadData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 140, 224, 255),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 80,
                backgroundImage: const NetworkImage(
                  "https://content.presentermedia.com/files/clipart/00030000/30857/casual_guy_icon_bust_800_wht.jpg",
                ),
              ),
              const SizedBox(height: 25),
              Text(_name, style: GoogleFonts.irishGrover(fontSize: 42)),

              const SizedBox(height: 40),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.pink[100],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.pink[300]!, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pinkAccent[200]!,
                      blurRadius: 20,
                      spreadRadius: 3,
                      offset: const Offset(10, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "🎉 Happy Birthday!",
                      style: GoogleFonts.irishGrover(
                        fontSize: 32,
                        color: Colors.pink[700],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "Wishing you a day filled with joy, laughter, and wonderful memories!",
                      style: TextStyle(fontSize: 16, color: Colors.pink[900]),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.cake, color: Colors.pink, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "$_age years old today!",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.celebration, color: Colors.purple, size: 28),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Birthday party starts at 6:00 PM today!",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _decrementAge,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white70,
                      foregroundColor: Colors.pink,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: const Icon(Icons.remove, size: 28),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: _navigateToChangeName,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink[400],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 14,
                      ),
                    ),
                    child: const Text(
                      "Change Name",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: _incrementAge,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white70,
                      foregroundColor: Colors.pink,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: const Icon(Icons.add, size: 28),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
