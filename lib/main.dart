
import 'package:flutter/material.dart';

void main() {
  runApp(const LabaPaadhaiApp());
}

class LabaPaadhaiApp extends StatelessWidget {
  const LabaPaadhaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'லாப பாதை',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> topics = const [
    'சிறு தொழில் தொடங்குவது எப்படி?',
    'குறைந்த முதலீட்டில் தொழில்',
    'முதலீடு மற்றும் லாப கணக்கு',
    'வாடிக்கையாளர்களை அதிகரிப்பது',
    'கடையை வளர்ப்பது எப்படி?',
    'வெற்றிகரமான தொழில் யோசனைகள்',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'லாப பாதை',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'சிறு தொழில் முதல் பெரிய வெற்றி வரை!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('உங்கள் தொழில் பயணத்தை இன்றே தொடங்குங்கள்.'),
          const SizedBox(height: 20),
          for (final topic in topics)
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.lightbulb,
                  color: Colors.green,
                ),
                title: Text(topic),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(title: topic),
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

class DetailPage extends StatelessWidget {
  final String title;

  const DetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'இந்த தொழில் வழிகாட்டி விரைவில் சேர்க்கப்படும்.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
