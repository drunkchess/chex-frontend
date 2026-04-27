import 'package:flutter/material.dart';
import 'players.dart';
class TournamentPage extends StatelessWidget {
  final Map data;

  const TournamentPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final tour = data['tour'];
    final info = tour['info'];

    return Scaffold(
      appBar: AppBar(
        title: Text(tour['name']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                /// 🖼️ IMAGE (ADD HERE)
                SizedBox(
                height: 200,
                width: double.infinity,
                child: Image.network(
                    tour['image'],
                    fit: BoxFit.cover,
                ),
                ),

                const SizedBox(height: 10),

                /// 📄 TEXT
                Text(
                tour['name'],
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                ),
                ),

                const SizedBox(height: 10),

                Text("📍 Location: ${info['location']}"),
                Text("♟️ Format: ${info['format']}"),
                Text("⏱️ Time Control: ${info['tc']}"),

                const SizedBox(height: 30),

                _buildButton(context, "Games", () {}),
                const SizedBox(height: 10),
                _buildButton(context, "Standings", () {}),
                const SizedBox(height: 10),
                _buildButton(context, "Players", () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                    builder: (context) => PlayersPage(
                        players: data['players'],
                    ),
                    ),
                );
                }),],
      )
      ),
    );
  }
}
Widget _buildButton(BuildContext context, String title, VoidCallback onTap) {
  return Card(
    margin: const EdgeInsets.symmetric(vertical: 6),
    child: ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}