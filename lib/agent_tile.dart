
import 'package:flutter/material.dart';
import 'agent.dart';

class AgentTile extends StatelessWidget {
  const AgentTile({
    super.key,
    required this.agent,

    required this.isPlayerOne, ////////To make the first agent with color////////////

    required this.isPlayerTwo, ///////////and the second agent with other color//////////////

    required this.onTap,
  });

  final Agent agent;

  final bool isPlayerOne; ////////To make the first agent with color////////////

  final bool isPlayerTwo; ///////////and the second agent with other color//////////////

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),

      //////////////style for two cards when user select two agents//////////////////

      child: Card(
        color: const Color(0xFF252525),

        elevation: (isPlayerOne || isPlayerTwo) ? 12 : 2,

        shadowColor: isPlayerOne
            ? const Color(0xFFFF4655)
            : isPlayerTwo
                ? const Color(0xFF00C8FF)
                : Colors.transparent,

        //////////////////////////////////////////////////////////////////

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),

          side: BorderSide(
            color: isPlayerOne
                ? const Color(0xFFFF4655)
                : isPlayerTwo
                    ? const Color(0xFF00C8FF)
                    : const Color(0xFF444444),

            width: (isPlayerOne || isPlayerTwo) ? 3 : 1,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Image.asset(
                agent.image,
                height: 125,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 8),

              Text(
                agent.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                agent.role.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFFFF4655),
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'ATTACK: ${agent.attack}',
                style: const TextStyle(color: Colors.white70),
              ),

              Text(
                'DEFENSE: ${agent.defense}',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
