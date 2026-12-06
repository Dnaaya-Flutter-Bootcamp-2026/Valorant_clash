import 'agent.dart';

////////////Agents //////////////
////////////Gekko because i am playing with this agent :) ///////////////////
Agent gekko = Agent(
  'Gekko',
  AgentRole.initiator,
  100,
  80,
  'Wingman',
  'assets/images/gekko.webp',
  'assets/audio/gekko_voice.mp3',
);
////////////Sova  ///////////////////
Agent sova = Agent(
  'Sova',
  AgentRole.initiator,
  90,
  75,
  'shockbolt',
  'assets/images/sova.webp',
  'assets/audio/sova_voice.mp3',
);

////////////////////////Sage///////////////
Agent sage = Agent(
  'Sage',
  AgentRole.sentinel,
  95,
  80,
  'healingorb',
  'assets/images/sage.webp',
  'assets/audio/sage_voice.mp3',
);
////////////////////Cypher////////////
///
Agent cypher = Agent(
  'Cypher',
  AgentRole.sentinel,
  85,
  70,
  'trapwire',
  'assets/images/cypher.webp',
  'assets/audio/cypher_voice.mp3',
);
//////////// Phoenix ///////////////////
Agent phoenix = Agent(
  'Phoenix',
  AgentRole.duelist,
  95,
  85,
  'curveball',
  'assets/images/phoenix.webp',
  'assets/audio/phoenix_voice.mp3',
);
//////////// jett ///////////////////
Agent jett  = Agent(
  'Jett',
  AgentRole.duelist,
  85,
  80,
  'bladestorm',
  'assets/images/jett.webp',
  'assets/audio/jett_voice.mp3',
);

//////////// Omen ///////////////////
Agent omen = Agent(
  'Omen',
  AgentRole.controller,
  90,
  85,
  'paranoia',
  'assets/images/omen.webp',
  'assets/audio/omen_voice.mp3',
);
//////////// brimstone  ///////////////////
Agent brimstone  = Agent(
  'Brimstone',
  AgentRole.controller,
  90,
  85,
  'incendiary',
  'assets/images/brimstone.webp',
  'assets/audio/brimstone_voice.mp3',
);


//////////////////////list of objects for easy pick/////////////////
///
List<Agent> allAgents = [
  gekko,
  sova,
  sage,
  cypher,
  phoenix,
  jett,
  omen,
  brimstone,
];