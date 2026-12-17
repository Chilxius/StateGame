class BattleState implements GameState
{
  Monster monster;
  Character character;
  String battleText;
  Button attackButton;
  Button runButton;
  Button healButton;
  int nextTick = millis() + 1000;
  boolean attacking;
  int attackStage = 0;
  boolean monsterDead;
  boolean characterDead;
  ArrayList<GhostWord> words = new ArrayList<GhostWord>();
  
  BattleState(GameData data)
  {
    monster = data.map.monsters.get(data.theCharacter.position);
    attackButton = new Button("Attack", (data.cartWidth/4), (data.cartHeight/5)*4, 150, 75);
    healButton = new Button("Heal", (data.cartWidth/4)*2, (data.cartHeight/5)*4, 150, 75);
    runButton = new Button("Run Away", (data.cartWidth/4)*3, (data.cartHeight/5)*4, 150, 75);
    character = data.theCharacter;
    battleText = monster.name + " approaches";
  }
  private void monsterAttack()
  {
    battleText = monster.name + " ";
    int choice = (int)random(4);
    if(choice == 3)
      battleText += monster.waste;
    else
    {
      battleText += monster.attacks[choice];
      int damage = -monster.attackDamage();
      character.changeHealth(damage);
      words.add( new GhostWord( damage, manager.data.defaultCharSize*1.5, manager.data.defaultCharSize*1.5, false ) );
    }
  }
  void update( GameData data )
  {
    for( GhostWord w: words )
      w.update();
      
    if (millis() < nextTick)
        return;
      
    if(characterDead)
    {
      manager.setState(new LoseState());
    }
    if(monsterDead)
    {
      data.map.tiles[(int)character.position.x][(int)character.position.y].clearTile();
      //Added this to help with balance, moved to below
      //if( character.maxHP < monster.difficulty * 30 )
      //{
      //  character.maxHP += monster.difficulty;
      //  character.HP += monster.difficulty;
      //  words.add( new GhostWord( monster.difficulty, data.defaultCharSize*1.5, data.defaultCharSize*1.5, true ) );
      //}
      manager.setState(new ExploreState(data));
    }
    if (attacking)
    {
      
      if (attackStage == 0)
      {
        int damage = (int)(character.power*random(0.8,1.4)) - monster.difficulty; //just added damage reduction - not tested yet
        battleText = "Dealt " + damage + " damage!";
        words.add( new GhostWord( -damage, data.cartWidth/2, data.cartHeight/3, false ) );
        monster.health-=damage;
        nextTick = millis() + 1000;
        attackStage = 1;
        if(monster.health <= 0) //Killed Monster
        {
          monsterDead = true;
          attacking = false;
          attackStage = 0;
          battleText += "\n" + monster.name + " perishes";
          if( character.maxHP < monster.difficulty * 30 )
          {
            character.maxHP += monster.difficulty;
            character.HP += monster.difficulty;
            words.add( new GhostWord( monster.difficulty, data.defaultCharSize*1.5, data.defaultCharSize*1.5, true ) );
          }
        }
      }
      else if (attackStage == 1 && !monsterDead)
      {
        monsterAttack();
        nextTick = millis() + 1000;
        if(character.HP <= 0)
          characterDead = true;
        attacking = false;
        attackStage = 0;
      }
    }
  }
  void display( GameData data )
  {
    background(#000000);
    data.setResolution( data.cartWidth, data.cartHeight );
    push();
    data.applyScale();
    
    fill(255);
    textAlign(CENTER);
    textSize(65);
    text(battleText, data.cartWidth/2, data.cartHeight/2+100);
    if(!monsterDead)
      image(monster.picture, data.cartWidth/2, data.cartHeight/3);
    attackButton.drawButton();
    runButton.drawButton();
    healButton.drawButton();
    
    
    fill(0);
    noTint();
    push();
    translate(data.defaultCharSize*1.5,90);
    rotate(-QUARTER_PI);
    square(0,0,data.defaultCharSize*2);
    int percentSize = max(0,int( data.defaultCharSize*1.5 * ( float(data.theCharacter.HP) /data.theCharacter.maxHP ) ) );
    rotate(QUARTER_PI);
    image( data.mapImages.get("heart frame"), 0, 5 );
    image( data.mapImages.get("heart"), 0, 5, percentSize, percentSize );
    pop();
    
    push();
    translate(data.defaultCharSize*1.5,240);
    rotate(-QUARTER_PI);
    square(0,0,data.defaultCharSize*2);
    int weaponLevel = max(min(1+data.theCharacter.power/10,10),1);
    image( data.mapImages.get("weapon"+weaponLevel), 0, 0 );
    pop();
    
    for( GhostWord w: words )
      w.display();
    
    pop();
  }
  void keyReact( StateManager manager, boolean pressed ){}
  void mouseReact( StateManager manager, boolean pressed )
  {
    if(attackButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
    {
      attacking = true;
    }
    if(healButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
    {
      if(manager.data.theCharacter.hasItem("healthpotion"))
      {
        manager.data.theCharacter.HP = manager.data.theCharacter.maxHP;
        manager.data.theCharacter.useItem("healthpotion");
        manager.data.sfx.get("gulp").play();
        battleText = "Feeling Refreshed";
      }
    }
    if(runButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
    {
      character.position = manager.data.previousPosition;
      manager.setState(new ExploreState(manager.data));
    }
  }
  
  void changeState( StateManager manager, GameState newState )
  {
    manager.setState(newState);
  }
  
  class GhostWord
  {
    PVector position;
    int timer;
    int movement;
    int value;
    
    GhostWord( int v, float x, float y, boolean up )
    {
      value = v;
      position = new PVector( x, y );
      timer = 500;
      movement = up?-1:1;
    }
    
    void update()
    {
      position.y += movement;
      timer-=5;
    }
    
    void display()
    {
      push();
      textSize(50);
      textAlign(CENTER,CENTER);
      fill(255,timer);
      text( (value>0?"+":"") + value, position.x, position.y );
      pop();
    }
  }
}
