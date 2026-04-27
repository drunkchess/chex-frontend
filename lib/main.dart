import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'tournament_landing.dart';
import 'players.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<Map<String, dynamic>> loadJson() async {
    final String jsonString =
        await rootBundle.loadString('assets/tournament_landing_data.json');
    return json.decode(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tournament App',
      home: FutureBuilder<Map<String, dynamic>>(
        future: loadJson(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.hasError) {
            return Scaffold(
              body: Center(child: Text("Error loading JSON")),
            );
          }

          return TournamentPage(data: snapshot.data!);
        },
      ),
    );
  }
}