import 'package:flutter/material.dart';

class PlayersPage extends StatelessWidget {
  final List players;

  const PlayersPage({super.key, required this.players});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Players"),
      ),
      body: ListView.builder(
        itemCount: players.length,
        itemBuilder: (context, index) {
          final p = players[index];

          return ListTile(
            leading: _buildFlag(p['fed']), // federation flag
            title: Text(
              "${p['title'] ?? ''} ${p['name']}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(p['fed'] ?? ''),
            trailing: Text("${p['rating']}"),
          );
        },
      ),
    );
  }

  /// 🏳️ Federation flag from assets
  Widget _buildFlag(String? fed) {
    if (fed == null) return const SizedBox(width: 30);

    return Image.asset(
      'assets/flags/${fed.toLowerCase()}.png',
      width: 30,
      height: 20,
      fit: BoxFit.cover,
    );
  }
}