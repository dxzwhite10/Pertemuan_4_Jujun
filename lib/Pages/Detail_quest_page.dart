import 'package:flutter/material.dart';

class DetailQuestPage extends StatelessWidget {
  final String quest;
  final String cost;
  final IconData icon; 
  final String description;

  const DetailQuestPage({
    super.key,
    required this.quest,
    required this.cost,
    required this.icon,
    required this.description,

  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Quest"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Center(
              child: Icon(icon, size: 80, color: Colors.amber),
            ),
            const SizedBox(height: 20),

            // Nama Quest
            Text(
              quest,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // Reward / Cost
            Text(
              "Reward: $cost",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Deskripsi (opsional)
            Text(
              "Deskripsi Quest:\n$description",
              style: TextStyle(fontSize: 14),
            ),

            const Spacer(),

            // Tombol
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context, false); // batal
                    },
                    child: Text("Batal"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, true); // 👉 kirim hasil accepted
                    },
                    child: Text("Ambil Quest"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}