import 'package:flutter/material.dart';
import 'agent.dart';

class VictoryScreen extends StatelessWidget {
  final Agent? winner;
  final int playerOneWins;
  final int playerTwoWins;

  const VictoryScreen({
    super.key,
    required this.winner,
    required this.playerOneWins,
    required this.playerTwoWins,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),

      appBar: AppBar(
        title: const Text(
          'VICTORY',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF4655),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
  const Text(
    'CHAMPION',
    style: TextStyle(
      color: Color(0xFFFF4655),
      fontSize: 32,
      fontWeight: FontWeight.bold,
      letterSpacing: 3,
    ),
  ),

  const SizedBox(height: 25),
if (winner != null) ...[
  Image.asset(
    winner!.image,
    height: 300,
    fit: BoxFit.contain,
  ),

  const SizedBox(height: 20),

  Text(
    winner!.name.toUpperCase(),
    style: const TextStyle(
      color: Colors.white,
      fontSize: 30,
      fontWeight: FontWeight.bold,
    ),
  ),
] else
  const Text(
    'MATCH DRAW!',
    style: TextStyle(
      color: Color(0xFFFF4655),
      fontSize: 30,
      fontWeight: FontWeight.bold,
    ),
  ),
const SizedBox(height: 25),

Text(
  'FINAL SCORE',
  style: TextStyle(
    color: Colors.white70,
    fontSize: 18,
    letterSpacing: 2,
  ),
),
const SizedBox(height: 40),

ElevatedButton(
  onPressed: () {
    Navigator.popUntil(context, (route) => route.isFirst);
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFFF4655),
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: 45,
      vertical: 18,
    ),
  ),
  child: const Text(
    'PLAY AGAIN',
    style: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
),

const SizedBox(height: 10),

Text(
  '$playerOneWins - $playerTwoWins',
  style: const TextStyle(
    color: Color(0xFFFF4655),
    fontSize: 32,
    fontWeight: FontWeight.bold,
  ),
),


],
        ),
      ),
    );
  }
}