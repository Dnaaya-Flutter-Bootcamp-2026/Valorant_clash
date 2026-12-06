
import 'package:flutter/material.dart';
import 'agent.dart';
import 'battle_logic.dart';
import 'victory_screen.dart';

class BattlePage extends StatefulWidget {
  final Agent playerOne;
  final Agent playerTwo;

  const BattlePage({
    super.key,
    required this.playerOne,
    required this.playerTwo,
  });
  @override
State<BattlePage> createState() => _BattlePageState();
}
class _BattlePageState extends State<BattlePage> {
  int currentRound = 1;

int playerOneWins = 0;
int playerTwoWins = 0;

int playerOneBonus = 0;
int playerTwoBonus = 0;

Agent? roundWinner;

bool roundPlayed = false;
bool matchFinished = false;
int playerOnePower = 0;
int playerTwoPower = 0;


void startRound() {
    if (roundPlayed) return;

  setState(() {
    playerOneBonus = generateAgentRoleBonus(widget.playerOne);
    playerTwoBonus = generateAgentRoleBonus(widget.playerTwo);
  });
}
void playRound() {
  setState(() {
    roundWinner = getRoundWinner(
      widget.playerOne,
      widget.playerTwo,
      playerOneBonus,
      playerTwoBonus,
    );
playerOnePower = calculateRoundPower(
  widget.playerOne,
  playerOneBonus,
);

playerTwoPower = calculateRoundPower(
  widget.playerTwo,
  playerTwoBonus,
);

    roundPlayed = true;

    if (roundWinner == widget.playerOne) {
      playerOneWins++;
    } else if (roundWinner == widget.playerTwo) {
      playerTwoWins++;
    }
if (playerOneWins >= 3 ||
    playerTwoWins >= 3 ||
    currentRound >= 5) {
  matchFinished = true;
}
  });
if (matchFinished) {
  Agent? matchWinner;

  if (playerOneWins > playerTwoWins) {
    matchWinner = widget.playerOne;
  } else if (playerTwoWins > playerOneWins) {
    matchWinner = widget.playerTwo;
  }

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => VictoryScreen(
        winner: matchWinner,
        playerOneWins: playerOneWins,
        playerTwoWins: playerTwoWins,
      ),
    ),
  );
}

}

void nextRound() {
  if (matchFinished) return;

  setState(() {
    currentRound++;
    roundPlayed = false;
    roundWinner = null;
    playerOneBonus = 0;
    playerTwoBonus = 0;
  });
}
String getMatchResult() {
  if (playerOneWins > playerTwoWins) {
    return '${widget.playerOne.name.toUpperCase()} WINS THE MATCH!';
  } else if (playerTwoWins > playerOneWins) {
    return '${widget.playerTwo.name.toUpperCase()} WINS THE MATCH!';
  } else {
    return 'MATCH DRAW!';
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),

      //////////////// App Bar ////////////////////

      appBar: AppBar(
        title: const Text(
          'BATTLE ARENA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF4655),
      ),

      //////////////// Battle Body ////////////////////

      body: Center(
  child: Column(
    children: [
      Expanded(
        child: Row(
          children: [

            //////////////// Player One ////////////////////

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    'PLAYER 1',
                    style: TextStyle(
                      color: Color(0xFFFF4655),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Image.asset(
                    widget.playerOne.image,
                    height: 220,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    widget.playerOne.name.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
///////////////////ability & attack////////////////////
const SizedBox(height: 15),

Text(
  'ATTACK: ${widget.playerOne.attack}',
  style: const TextStyle(
    color: Color(0xFFFF4655),
    fontSize: 16,
  ),
),

Text(
  'DEFENSE: ${widget.playerOne.defense}',
  style: const TextStyle(
    color: Colors.white,
    fontSize: 16,
  ),
),

Text(
  'ABILITY: ${widget.playerOne.ability.toUpperCase()}',
  style: const TextStyle(
    color: Colors.white70,
    fontSize: 14,
  ),
),
if (roundPlayed) ...[
  const SizedBox(height: 10),

  Text(
    'BONUS: +$playerOneBonus',
    style: const TextStyle(
      color: Colors.green,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),

  Text(
    'TOTAL POWER: $playerOnePower',
    style: const TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),
],

                ],
              ),
            ),

            //////////////// VS ////////////////////

            const Text(
              'VS',
              style: TextStyle(
                color: Color(0xFFFF4655),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            //////////////// Player Two ////////////////////

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const Text(
                    'PLAYER 2',
                    style: TextStyle(
                      color: Color(0xFF00C8FF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Image.asset(
                    widget.playerTwo.image,
                    height: 220,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    widget.playerTwo.name.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
///////////////////player 2 attack & defense////////////////////
const SizedBox(height: 15),

Text(
  'ATTACK: ${widget.playerTwo.attack}',
  style: const TextStyle(
    color: Color(0xFFFF4655),
    fontSize: 16,
  ),
),

Text(
  'DEFENSE: ${widget.playerTwo.defense}',
  style: const TextStyle(
    color: Colors.white,
    fontSize: 16,
  ),
),

Text(
  'ABILITY: ${widget.playerTwo.ability.toUpperCase()}',
  style: const TextStyle(
    color: Colors.white70,
    fontSize: 14,
  ),
),
if (roundPlayed) ...[
  const SizedBox(height: 10),

  Text(
    'BONUS: +$playerTwoBonus',
    style: const TextStyle(
      color: Colors.green,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),

  Text(
    'TOTAL POWER: $playerTwoPower',
    style: const TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),
],

                ],
              ),
            ),

          ],
        ),
      ),
    
 //////////////// Round & Score ////////////////////

      Text(
        'ROUND $currentRound / 5',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 10),

      Text(
        '$playerOneWins - $playerTwoWins',
        style: const TextStyle(
          color: Color(0xFFFF4655),
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
if (roundPlayed)
  Text(
    roundWinner == null
        ? 'DRAW!'
        : roundWinner == widget.playerOne
            ? 'PLAYER 1 WINS!'
            : 'PLAYER 2 WINS!',
    style: const TextStyle(
      color: Color(0xFFFF4655),
      fontSize: 22,
      fontWeight: FontWeight.bold,
    ),
  ),
if (matchFinished)
  Text(
    getMatchResult(),
    textAlign: TextAlign.center,
    style: const TextStyle(
      color: Color(0xFFFF4655),
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  ),

      const SizedBox(height: 20),
ElevatedButton(
  onPressed: matchFinished
      ? null
      : () {
          if (roundPlayed) {
            nextRound();
          } else {
            startRound();
            playRound();
          }
        },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFFF4655),
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: 40,
      vertical: 15,
    ),
  ),
  child: Text(
  matchFinished
      ? 'MATCH FINISHED'
      : roundPlayed
          ? 'NEXT ROUND'
          : 'FIGHT!',
    style: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
),

const SizedBox(height: 20),




    ],
  ),
    ),
);
  }
}
