class BattleState implements GameState
{
  Monster monster;
  Button attackButton;
  Button runButton;
  Button healButton;
  
  BattleState(GameData data)
  {
    monster = data.map.monsters.get(data.theCharacter.position);
    attackButton = new Button("Attack", (data.cartWidth/4), (data.cartHeight/5)*4, 150, 75);
    healButton = new Button("Heal", (data.cartWidth/4)*2, (data.cartHeight/5)*4, 150, 75);
    runButton = new Button("Run Away", (data.cartWidth/4)*3, (data.cartHeight/5)*4, 150, 75);
  }
  void update( GameData data )
  {
    
  }
  void display( GameData data )
  {
    background(#000000);
    data.setResolution( data.cartWidth, data.cartHeight );
    push();
    data.applyScale();
    image(monster.picture, data.cartWidth/2, data.cartHeight/3);
    attackButton.drawButton();
    runButton.drawButton();
    healButton.drawButton();
    pop();
  }
  void keyReact( StateManager manager, boolean pressed ){}
  void mouseReact( StateManager manager, boolean pressed )
  {
  }
  
  void changeState( StateManager manager, GameState newState )
  {
    manager.setState(newState);
  }
}
