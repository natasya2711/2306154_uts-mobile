import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/login_page.dart';
import 'pages/detail_quest_page.dart';
import 'widgets/header_widget.dart';
import 'widgets/chip_widget.dart';
import 'widgets/quest_widget.dart';
import 'models/quest_data.dart';
import 'models/quest_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adventure Guild',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0EA5E9),
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<QuestModel> _quests = questData;

  @override
  Widget build(BuildContext context) {
    final player =
        ModalRoute.of(context)!.settings.arguments as PlayerData;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Adventure Guild",
          style: GoogleFonts.cinzelDecorative(
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0C4A6E),
            ),
          ),
        ),
        backgroundColor: const Color(0xFFBAE6FD),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with player data
            HeaderWidget(player: player),
            const SizedBox(height: 12),

            // Stats chips
            Row(
              children: [
                ChipWidget(
                    color: const Color(0xFFEF4444),
                    icon: Icons.favorite,
                    value: 80,
                    label: "HP"),
                const SizedBox(width: 8),
                ChipWidget(
                    color: const Color(0xFF3B82F6),
                    icon: Icons.shield,
                    value: 100,
                    label: "Shield"),
                const SizedBox(width: 8),
                ChipWidget(
                    color: const Color(0xFFF97316),
                    icon: Icons.local_fire_department,
                    value: 170,
                    label: "Damage"),
              ],
            ),
            const SizedBox(height: 16),

            // Quest list title
            Text(
              "Today's Quest",
              style: GoogleFonts.cinzelDecorative(
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0369A1),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Quest list
            Expanded(
              child: ListView.separated(
                itemCount: _quests.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  return QuestWidget(
                    quest: _quests[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailQuestPage(
                            quest: _quests[index],
                            onQuestTaken: () {
                              setState(() {});
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
