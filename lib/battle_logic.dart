import 'dart:math';
import 'agent.dart';

//////////--------- Ability Bonus --------////////////////////

int getAbilityBonus(Agent agent) {

  switch (agent.name) {

    case 'Gekko':
      return 15;

    case 'Sova':
      return 12;

    case 'Sage':
      return 18;

    case 'Cypher':
      return 14;

    case 'Phoenix':
      return 16;

    case 'Jett':
      return 20;

    case 'Omen':
      return 15;

    case 'Brimstone':
      return 13;

    default:
      return 0;
  }
}


///////////////------------/ Total Agent Power /-------///////////////////

int calculateAgentPower(Agent agent) {

  int abilityBonus = getAbilityBonus(agent);

  int totalPower =
      agent.attack + agent.defense + abilityBonus;

  return totalPower;
}


////////////---------- Agents Power ---------////////////////////

Agent? getWinner(Agent playerOne, Agent playerTwo) {

  int playerOnePower = calculateAgentPower(playerOne);

  int playerTwoPower = calculateAgentPower(playerTwo);

  if (playerOnePower > playerTwoPower) {
    return playerOne;

  } else if (playerTwoPower > playerOnePower) {
    return playerTwo;

  } else {
    return null;
  }
}


///////********* over time ********////////////////////

int getRoundBonus(int roundNumber) {

  switch (roundNumber) {

    case 1:
      return 10;

    case 2:
      return 15;

    case 3:
      return 20;

    case 4:
      return 25;

    case 5:
      return 30;

    default:
      return 0;
  }
}


//////// Calculate Round Power ////////////

int calculateRoundPower(Agent agent, int roleBonus) {

  int agentPower = calculateAgentPower(agent);

  int totalRoundPower = agentPower + roleBonus;

  return totalRoundPower;
}


///////// Generate Random Bonus /////////

int generateRandomBonus(int min, int max) {

  Random random = Random();

  return min + random.nextInt(max - min + 1);
}


////// Agent Role Bonus ////////////////

int generateAgentRoleBonus(Agent agent) {

  switch (agent.role) {

    case AgentRole.duelist:
      return generateRandomBonus(10, 25);

    case AgentRole.sentinel:
      return generateRandomBonus(15, 30);

    case AgentRole.controller:
      return generateRandomBonus(10, 20);

    case AgentRole.initiator:
      return generateRandomBonus(12, 25);
  }
}

////////---------Get Round Winner ///////////

Agent? getRoundWinner(
  Agent playerOne,
  Agent playerTwo,
  int playerOneBonus,
  int playerTwoBonus,
) {

  int playerOnePower =
      calculateRoundPower(playerOne, playerOneBonus);

  int playerTwoPower =
      calculateRoundPower(playerTwo, playerTwoBonus);

  if (playerOnePower > playerTwoPower) {
    return playerOne;

  } else if (playerTwoPower > playerOnePower) {
    return playerTwo;

  } else {
    return null;
  }
}

