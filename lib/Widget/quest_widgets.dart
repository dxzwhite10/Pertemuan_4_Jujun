import 'package:flutter/material.dart';
import 'package:jujunmunawar_2306148_4/Pages/Detail_quest_page.dart';
class QuestWidget extends StatefulWidget {
  final String quest;
  final String cost;
  final Color textColor;
  final IconData icon;
  final String description; 

  const QuestWidget({
    super.key,
    required this.quest,
    required this.cost,
    required this.textColor,
    required this.icon,
    required this.description, 
  });

  @override
  State<QuestWidget> createState() => _QuestWidgetState();
}

class _QuestWidgetState extends State<QuestWidget> {
  bool isAccepted = false; // 

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        // Navigasi ke DetailQuestPage
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailQuestPage(
              quest: widget.quest,
              cost: widget.cost,
              icon: widget.icon,
              description: widget.description, // Contoh deskripsi, bisa disesuaikan", 
            ),
          ),
        );

        // Setelah kembali dari DetailQuestPage, tandai quest sebagai accepted
        setState(() {
          isAccepted = true;
        });

      },
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isAccepted
              ? Colors.green.withAlpha(40) // 
              : Colors.purpleAccent.withAlpha(40),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isAccepted
                ? Colors.green
                : Colors.purpleAccent.withAlpha(70),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isAccepted ? Colors.greenAccent : Colors.amberAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isAccepted
                    ? Icons.check_circle // 
                    : widget.icon,       // 
                color: isAccepted ? Colors.green : Colors.amber,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.quest,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      decoration: isAccepted
                          ? TextDecoration.lineThrough // opsional coret
                          : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.cost,
                    style: TextStyle(
                      color: widget.textColor,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}