
import 'package:flutter/material.dart';
import 'agent.dart';
import 'agent_data.dart';
import 'agent_tile.dart';
import 'battle_page.dart';
import 'package:audioplayers/audioplayers.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    final AudioPlayer audioPlayer = AudioPlayer();
  Agent? selectedAgent;
  Agent? secondAgent;
  int? activePlayer;
////////////int to make changes if we need to change the selected agent//////////
  /////////////////for select 2 agent to start battle////////////////////
  ///////voices//////////
  Future<void> playAgentVoice(Agent agent) async {
    await audioPlayer.stop();

    await audioPlayer.play(
      AssetSource(
        agent.voiceLine.replaceFirst('assets/', ''),
      ),
    );
  }
///////////////////////app bar////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
appBar: AppBar(
  backgroundColor: const Color(0xFFFF4655),
  foregroundColor: Colors.white,
  elevation: 4,

  title: Row(
    mainAxisSize: MainAxisSize.min,
    children: [

      Image.asset(
        'assets/images/logo_agents_page.png',
        width: 35,
        height: 35,
      ),

      const SizedBox(width: 12),

      const Text(
        'VALORANT CLASH',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),

    ],
  ),

  centerTitle: true,
),


      //////////////////////Grid View for cards for each agents////////////////////////

      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),

              itemCount: allAgents.length,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68, ////Card Dimensions//
                crossAxisSpacing: 10, ////Space between coulmns////
                mainAxisSpacing: 10, ///////space between rows//////////
              ),

              itemBuilder: (context, index) {
                return AgentTile(
                  agent: allAgents[index],

                  isPlayerOne: selectedAgent == allAgents[index],

                  isPlayerTwo: secondAgent == allAgents[index],

                  onTap: () {
                    playAgentVoice(allAgents[index]);
                    //////////////to stop user from choose the same agent/////////////////////////////

                    if (selectedAgent == allAgents[index] ||
                        secondAgent == allAgents[index]) {
                      return;
                    }

                    /////////////////////////////////////////////////////

                    setState(() {
                      if (selectedAgent == null) {
                        selectedAgent = allAgents[index];

                      } else if (secondAgent == null) {
                        secondAgent = allAgents[index];
                      
                      ///////////This for int if we change our decision for agent selection////
                       } else if (activePlayer == 1) {
                        selectedAgent = allAgents[index];
                        activePlayer = null;
                        } else if (activePlayer == 2) {
                          secondAgent = allAgents[index];
                          activePlayer = null;

                      } else {
                        print('Both Agents are selected!');
                      }
                    });
                  },
                );
              },
            ),
          ),

//////////////////////for re choose the agents/////////////////////////

if (selectedAgent != null && secondAgent != null)
  Row(
    children: [
      Expanded(
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              activePlayer = 1;
            });
          },
style: ElevatedButton.styleFrom(
    backgroundColor: activePlayer == 1
        ? const Color(0xFFFF4655)
        : Colors.grey[800],
    foregroundColor: Colors.white,
  ),

          child: const Text('Change Player 1'),
        ),
      ),

      const SizedBox(width: 10),

      Expanded(
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              activePlayer = 2;
            });
          },
style: ElevatedButton.styleFrom(
  backgroundColor: activePlayer == 2
      ? const Color(0xFF00C8FF)
      : Colors.grey[800],
  foregroundColor: Colors.white,
),


          child: const Text('Change Player 2'),
        ),
      ),
    ],
  ),









          //////////////////////button for start clash/////////////////////////////

          ElevatedButton(
  onPressed: selectedAgent == null || secondAgent == null
      ? null
      : () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BattlePage(
                playerOne: selectedAgent!,
                playerTwo: secondAgent!,
              ),
            ),
          );
        },
            ////////////////////to be sure that user select agent///////////////////

            style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFFF4655),
    foregroundColor: Colors.white,
    minimumSize: const Size(double.infinity, 55),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(5),
    ),
  ),

            child: const Text(
              'START CLASH',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
