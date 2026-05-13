import 'package:flutter/material.dart';
import '../models/quest_model.dart';

class QuestWidget extends StatelessWidget {
  final QuestModel quest;
  final VoidCallback? onTap;

  const QuestWidget({super.key, required this.quest, this.onTap});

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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFBAE6FD), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF38BDF8).withAlpha(30),
              blurRadius: 6,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            // Status icon
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: quest.isTaken
                    ? const Color(0xFF0EA5E9).withAlpha(30)
                    : const Color(0xFFBAE6FD).withAlpha(80),
                shape: BoxShape.circle,
                border: Border.all(
                  color: quest.isTaken
                      ? const Color(0xFF0EA5E9)
                      : const Color(0xFF7DD3FC),
                  width: 1.5,
                ),
              ),
              child: Icon(
                quest.isTaken
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                size: 20,
                color: quest.isTaken
                    ? const Color(0xFF0EA5E9)
                    : const Color(0xFF7DD3FC),
              ),
            ),
            const SizedBox(width: 12),

            // Title & Rank
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quest.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: quest.isTaken
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF0C4A6E),
                      decoration: quest.isTaken
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Rank: ${quest.rank}",
                    style: TextStyle(
                      fontSize: 12,
                      color: _rankColor(quest.rank),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow
            Icon(
              Icons.chevron_right,
              color: const Color(0xFF7DD3FC),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
