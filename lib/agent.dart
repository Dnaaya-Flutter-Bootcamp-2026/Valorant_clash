enum AgentRole {
  duelist,
  sentinel,
  controller,
  initiator,
}
/////////////////Properties////////////
class Agent {
  String name;  
  AgentRole role;
  int attack;
  int defense;
  String ability;
  String image;
  String voiceLine;
///////////////////////Constructor///////////////////
  Agent(
    this.name,
    this.role,
    this.attack,
    this.defense,
    this.ability,
    this.image,
    this.voiceLine
  );
}