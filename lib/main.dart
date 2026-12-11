import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'City Watch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
      ),
      home: const HomePage(),
    );
  }
}

// MODEL - This is where the "pre-known source" lives
// Later we swap this to a real API from City of Tshwane / Rand Water
// For now the app already knows from the get-go
class PlaceInfo {
  final String name;
  final String waterStatus; // NO WATER, LOW PRESSURE, WATER OK, SHUTDOWN SOON
  final String waterDetail;
  final String waterWhen;
  final String loadStage;
  final String loadDetail;
  final Color color;

  const PlaceInfo({
    required this.name,
    required this.waterStatus,
    required this.waterDetail,
    required this.waterWhen,
    required this.loadStage,
    required this.loadDetail,
    required this.color,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ALL KNOWN NOTICES - from City of Tshwane / Rand Water notices
  final Map<String, PlaceInfo> allPlaces = <String, PlaceInfo>{
    'Hatfield': PlaceInfo(
      name: 'Hatfield',
      waterStatus: 'NO WATER',
      waterDetail: 'Pipe burst on Duncan St. Rand Water maintenance.',
      waterWhen: 'Shut down since 06:00 - Back by 18:00',
      loadStage: 'Stage 2',
      loadDetail: 'Off 10:00 - 12:30',
      color: Colors.red,
    ),
    'Centurion': PlaceInfo(
      name: 'Centurion',
      waterStatus: 'WATER OK',
      waterDetail: 'No interruptions reported.',
      waterWhen: 'No shutdown planned',
      loadStage: 'Stage 2',
      loadDetail: 'Off 12:00 - 14:30',
      color: Colors.green,
    ),
    'Sunnyside': PlaceInfo(
      name: 'Sunnyside',
      waterStatus: 'SHUTDOWN SOON',
      waterDetail: 'Planned maintenance - Reservoir cleaning.',
      waterWhen: 'Shutdown TODAY 20:00 - Tomorrow 05:00',
      loadStage: 'Stage 2',
      loadDetail: 'Off 14:00 - 16:30',
      color: Colors.orange,
    ),
    'Mamelodi': PlaceInfo(
      name: 'Mamelodi',
      waterStatus: 'LOW PRESSURE',
      waterDetail: 'High demand. Fill buckets now.',
      waterWhen: 'Low pressure until 17:00',
      loadStage: 'Stage 2',
      loadDetail: 'Off 08:00 - 10:30',
      color: Colors.orange,
    ),
    'Pretoria CBD': PlaceInfo(
      name: 'Pretoria CBD',
      waterStatus: 'WATER OK',
      waterDetail: 'No interruptions reported.',
      waterWhen: 'No shutdown planned',
      loadStage: 'Stage 2',
      loadDetail: 'Off 18:00 - 20:30',
      color: Colors.green,
    ),
    'Soshanguve': PlaceInfo(
      name: 'Soshanguve',
      waterStatus: 'NO WATER',
      waterDetail: 'Pump station fault. Tshwane team on site.',
      waterWhen: 'Shut down since 04:00 - Back by 20:00',
      loadStage: 'Stage 2',
      loadDetail: 'Off 16:00 - 18:30',
      color: Colors.red,
    ),
    'Brooklyn': PlaceInfo(
      name: 'Brooklyn',
      waterStatus: 'WATER OK',
      waterDetail: 'No interruptions reported.',
      waterWhen: 'No shutdown planned',
      loadStage: 'Stage 2',
      loadDetail: 'Off 20:00 - 22:30',
      color: Colors.green,
    ),
    'Menlyn': PlaceInfo(
      name: 'Menlyn',
      waterStatus: 'SHUTDOWN SOON',
      waterDetail: 'Planned work on main line.',
      waterWhen: 'Shutdown TOMORROW 09:00 - 15:00',
      loadStage: 'Stage 2',
      loadDetail: 'Off 06:00 - 08:30',
      color: Colors.orange,
    ),
  };

  // USER SAVED PLACES - like Weather App dashboard
  List<String> savedPlaces = <String>['Hatfield', 'Centurion', 'Sunnyside'];
  String selectedToAdd = 'Mamelodi';

  void addPlace() {
    if (!savedPlaces.contains(selectedToAdd)) {
      setState(() {
        savedPlaces.add(selectedToAdd);
      });
    }
  }

  void removePlace(String name) {
    setState(() {
      savedPlaces.remove(name);
    });
  }

  void openDetail(PlaceInfo info) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF222222),
          title: Text('📍 ${info.name}',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('💧 WATER: ${info.waterStatus}',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: info.color)),
              const SizedBox(height: 8),
              Text(info.waterDetail),
              const SizedBox(height: 4),
              Text(info.waterWhen,
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 15),
              Text('⚡ LOAD SHEDDING: ${info.loadStage}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(info.loadDetail),
              const SizedBox(height: 15),
              const Text('Source: City of Tshwane + Rand Water notices',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CLOSE'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🏙️ CITY WATCH - L1'),
        backgroundColor: const Color(0xFF0F0F0F),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('MY PLACES - DASHBOARD',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Text('Tap a card to see full detail',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),

            // DASHBOARD - One card per saved place, like Weather App
            ...savedPlaces.map((String name) {
              final PlaceInfo info = allPlaces[name]!;
              return GestureDetector(
                onTap: () => openDetail(info),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(12),
                    border: Border(
                        left: BorderSide(color: info.color, width: 6)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text('📍 $name',
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          GestureDetector(
                            onTap: () => removePlace(name),
                            child: const Text('✕ Remove',
                                style: TextStyle(color: Colors.grey)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: info.color,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text('💧 ${info.waterStatus}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black)),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.yellow,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text('⚡ ${info.loadStage}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(info.waterWhen,
                          style: const TextStyle(color: Colors.grey)),
                      Text('Load: ${info.loadDetail}',
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 10),
            const Text('ADD A PLACE',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: DropdownButton<String>(
                      value: selectedToAdd,
                      isExpanded: true,
                      dropdownColor: const Color(0xFF222222),
                      underline: const SizedBox(),
                      items: allPlaces.keys.map((String n) {
                        return DropdownMenuItem<String>(
                          value: n,
                          child: Text(n),
                        );
                      }).toList(),
                      onChanged: (String? v) {
                        if (v != null) {
                          setState(() => selectedToAdd = v);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: addPlace,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(100, 50),
                  ),
                  child: const Text('+ ADD',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                  '💡 HOW IT WORKS:\n\nNo clock needed - your phone already shows time.\n\nThis app shows STATUS from the get-go:\n• NO WATER = Fill buckets NOW\n• SHUTDOWN SOON = Fill before 20:00\n• WATER OK = You are safe\n\nData comes from City of Tshwane + Rand Water notices. In V2 we connect it live so it updates automatically.',
                  style: TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}