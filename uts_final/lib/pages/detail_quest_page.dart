import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/quest_model.dart';

class DetailQuestPage extends StatefulWidget {
  final QuestModel quest;
  final VoidCallback onQuestTaken;

  const DetailQuestPage({
    super.key,
    required this.quest,
    required this.onQuestTaken,
  });

  @override
  State<DetailQuestPage> createState() => _DetailQuestPageState();
}

class _DetailQuestPageState extends State<DetailQuestPage> {
  late bool _isTaken;

  @override
  void initState() {
    super.initState();
    _isTaken = widget.quest.isTaken;
  }

  Color _rankColor(String rank) {
    switch (rank.toUpperCase()) {
      case 'SSS':
        return const Color(0xFFDC2626);
      case 'SS':
        return const Color(0xFFEA580C);
      case 'S':
        return const Color(0xFFD97706);
      case 'A':
        return const Color(0xFF7C3AED);
      case 'B':
        return const Color(0xFF2563EB);
      case 'C':
        return const Color(0xFF0891B2);
      case 'D':
        return const Color(0xFF16A34A);
      case 'E':
        return const Color(0xFF65A30D);
      default:
        return const Color(0xFF6B7280);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        title: Text(
          "Detail Page",
          style: GoogleFonts.cinzelDecorative(
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0C4A6E),
            ),
          ),
        ),
        backgroundColor: const Color(0xFFBAE6FD),
        iconTheme: const IconThemeData(color: Color(0xFF0369A1)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quest Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: Image.network(
                widget.quest.imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: 200,
                  color: const Color(0xFFBAE6FD),
                  child: const Icon(Icons.image, size: 60, color: Color(0xFF7DD3FC)),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + Rank row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.quest.title,
                          style: GoogleFonts.cinzelDecorative(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0C4A6E),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _rankColor(widget.quest.rank).withAlpha(20),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: _rankColor(widget.quest.rank), width: 1.5),
                        ),
                        child: Text(
                          "Rank ${widget.quest.rank}",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _rankColor(widget.quest.rank),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Description section
                  _sectionLabel("Description"),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFBAE6FD)),
                    ),
                    child: Text(
                      widget.quest.desc,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF075985),
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Reward section
                  _sectionLabel("Reward"),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF9C3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFDE047)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFD97706), size: 20),
                        const SizedBox(width: 8),
                        Text(
                          widget.quest.reward,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF92400E),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Take Quest button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isTaken
                            ? const Color(0xFF94A3B8)
                            : const Color(0xFF0EA5E9),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: _isTaken ? 0 : 4,
                      ),
                      onPressed: _isTaken
                          ? null
                          : () {
                              setState(() {
                                _isTaken = true;
                                widget.quest.isTaken = true;
                              });
                              widget.onQuestTaken();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                      "Quest \"${widget.quest.title}\" has been taken!"),
                                  backgroundColor: const Color(0xFF0EA5E9),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                      icon: Icon(
                        _isTaken ? Icons.check_circle : Icons.add_task,
                        size: 20,
                      ),
                      label: Text(
                        _isTaken ? "Quest Taken" : "Take Quest",
                        style: GoogleFonts.cinzelDecorative(
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: Color(0xFF0369A1),
        letterSpacing: 0.5,
      ),
    );
  }
}
