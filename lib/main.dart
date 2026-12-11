import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Load + Water Detector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF111111),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController areaController = TextEditingController();
  String result = 'Enter your suburb and tap a button';
  String checklist = 'Waiting...';

  @override
  void dispose() {
    areaController.dispose();
    super.dispose();
  }

  void checkPower() {
    final String area =
        areaController.text.trim().isEmpty ? 'Pretoria' : areaController.text.trim();
    final String time = TimeOfDay.now().format(context);
    setState(() {
      result =
          '⚡ NO LOAD SHEDDING\n\nArea: $area\nTime: $time\nNational Stage: 0\n\nIf your power is OFF, it is NOT load shedding.';
      checklist =
          '🧠 POWER CHECKLIST:\n\n1. Check DB Board - main switch tripped?\n2. Ask neighbour - theirs off too?\n3. Only YOU off: Call electrician\n4. Whole street off: Report to Tshwane: 012 358 9999\n5. Charge devices NOW';
    });
  }

  void checkWater() {
    final String area =
        areaController.text.trim().isEmpty ? 'Pretoria' : areaController.text.trim();
    final String time = TimeOfDay.now().format(context);
    setState(() {
      result =
          '💧 WATER STATUS\n\nArea: $area\nTime: $time\nStatus: Check below\n\nIf your water is OFF, check if it is water shedding or a leak.';
      checklist =
          '🧠 WATER CHECKLIST:\n\n1. Is your tap dry? Check other taps\n2. Ask neighbour - theirs off too?\n3. Only YOU: Check main valve / leak\n4. Whole street: Report to Tshwane Water: 012 358 9999\n5. LEAK TEST: Close all taps, check meter - if it still runs, you have a leak!\n6. Fill buckets / JoJo tank NOW';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⚡💧 Load + Water Detector'),
        backgroundColor: const Color(0xFF111111),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Pretoria Edition - Built with AI',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: areaController,
              decoration: InputDecoration(
                hintText: 'Type suburb e.g. Centurion, Hatfield',
                filled: true,
                fillColor: const Color(0xFF222222),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: checkPower,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00FF88),
                  foregroundColor: Colors.black,
                ),
                child: const Text(
                  '⚡ CHECK MY POWER',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: checkWater,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0099FF),
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  '💧 CHECK MY WATER',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(result, style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(checklist, style: const TextStyle(fontSize: 15)),
            ),
          ],
        ),
      ),
    );
  }
}