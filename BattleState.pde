class BattleState implements GameState
{
  Monster monster;
  Button attackButton;
  Button runButton;
  Button healButton;
  
  BattleState(GameData data)
  {
    monster = data.map.monsters.get(data.theCharacter.position);
  }
  void update( GameData data )
  {
    
  }
  void display( GameData data )
  {
    data.setResolution( data.cartWidth, data.cartHeight );
    push();
    data.applyScale();
    image(monster.picture, data.cartWidth/2, data.cartHeight/3);
    attackButton = new Button("Attack", (data.cartWidth/4), data.cartHeight/5, 150, 75);
    runButton = new Button("Run Away", (data.cartWidth/4)*2, data.cartHeight/5, 150, 75);
    healButton = new Button("Heal", (data.cartWidth/4)*3, data.cartHeight/5, 150, 75);
    pop();
  }
  void keyReact( StateManager manager, boolean pressed ){}
  void mouseReact( StateManager manager, boolean pressed ){}
  
  void changeState( StateManager manager, GameState newState )
  {
    manager.setState(newState);
  }
}
