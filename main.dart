import 'package:flutter/material.dart';

void main() {
  runApp(const HindiKidsApp());
}

class HindiKidsApp extends StatelessWidget {
  const HindiKidsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.amber),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int stars = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('नमस्ते! चलो हिंदी सीखें'),
        actions: [
          IconButton(
            icon: const Icon(Icons.star, color: Colors.amber),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TreasureBoxScreen(stars: stars)),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => SwarScreen(onAddStar: () {
                            setState(() => stars++);
                          })),
                );
              },
              child: const Text('स्वर (अ-अः)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('व्यंजन (क-ज्ञ)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ChitraKathaScreen()),
                );
              },
              child: const Text('चित्र कथा'),
            ),
          ],
        ),
      ),
    );
  }
}

class SwarScreen extends StatelessWidget {
  final VoidCallback onAddStar;
  const SwarScreen({super.key, required this.onAddStar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('स्वर सीखें')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('अ से अनार',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                onAddStar();
                Navigator.pop(context);
              },
              child: const Text('सही उत्तर पर आगे बढ़ें'),
            )
          ],
        ),
      ),
    );
  }
}

class ChitraKathaScreen extends StatelessWidget {
  const ChitraKathaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('चित्र कथा')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ActivityScreen()),
            );
          },
          child: const Text('कहानी देखें और खेलें'),
        ),
      ),
    );
  }
}

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('मज़ेदार खेल')),
      body: Center(child: const Text('चित्र से सही अक्षर मिलाएँ!')),
    );
  }
}

class TreasureBoxScreen extends StatelessWidget {
  final int stars;
  const TreasureBoxScreen({super.key, required this.stars});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('खजाना बॉक्स')),
      body: Center(
          child:
              Text('आपके पास $stars सितारे हैं!', style: const TextStyle(fontSize: 24))),
    );
  }
}
