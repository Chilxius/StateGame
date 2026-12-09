class TrapState implements GameState
{
  //Variables
  ArrayList<Button> buttons = new ArrayList<Button>();
  boolean pickedOption, damaged, noItem, run;
  String action = "avoid", item;
  PImage trapPic, outcomePic;
  int lHeight, lWidth;
  
  //Constructor
  TrapState(GameData data, char code)
  {
    lWidth = data.lilWidth; lHeight = data.lilHeight;
    pickTrap(data, code); pickOutcome(data, code);
    
    buttons.add(new Button("Attempt to " + action, 289, lHeight - 154, (lWidth - 100)/3, 190));
    buttons.add(new Button("Attempt to run away", 768, lHeight - 154, (lWidth - 100)/3, 190));
    buttons.add(new Button("Attempt to use " + item, 1248, lHeight - 154, (lWidth - 100)/3, 190));
    buttons.add(new Button("Continue", data.lilWidth / 2, lHeight - 100, 300, 100));
    
    //Marks player does not have the required item for the trap
    if(!(data.theCharacter.hasItem(item))) {noItem = true; buttons.get(2).tintButton();}
  }
  
  //Methods
  void update(GameData data) {}
  
  void display( GameData data ) 
  {
    background(#1c1f1c);
    
    data.setResolution( data.lilWidth, data.lilHeight ); push(); data.applyScale();
    
    //Picks which screen based off if there was a picked option or not
    if(!pickedOption)
    {
      for(int i = 0; i < buttons.size() - 1; i++) { buttons.get(i).drawButton(); }
    
      fill(#545C52);
      stroke(#545C52);
      rectMode(CENTER);
      image(trapPic, lWidth/2, lHeight/2 - 100);
    }
    else if(run)
    {
      buttons.get(buttons.size() - 1).drawButton();
      
      if(damaged) { text("You slipped up and you took Five damaged", lWidth/2, lHeight/2); }
      else        { text("You successfully ran away the trap!", lWidth/2, lHeight/2);      }
    }
    else
    {
      image(outcomePic, lWidth/2, lHeight/2 - 100);
      buttons.get(buttons.size() - 1).drawButton();
      textAlign(CENTER, CENTER); textSize(50); fill(255);
      
      if(damaged) { text("You slipped up and you took Five damaged", lWidth/2, lHeight/2); }
      else        { text("You successfully passed the trap!", lWidth/2, lHeight/2);        }
    }
    
    pop();
  }
  
  void keyReact( StateManager manager, boolean pressed ) {}
  
  void mouseReact( StateManager manager, boolean pressed ) 
  {
    for(int i = 0; i < buttons.size(); i++)
    {
      if(i == 2 && noItem)        { continue; } //Disables item button if you have no items
      if(i == 3 && !pickedOption) { return;   } //Continue button can't get click too early
      if(pickedOption)            { i = 3;    } //Other buttons can't get click later
      
      Button b = buttons.get(i);
      if(b.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
      {
        if(i == 0)
        {
          if(random(10) < 4) { damaged = true; manager.data.theCharacter.changeHealth(-5);}
          pickedOption = true; 
        }
        else if(i == 1)
        {
          if(random(10) < 1) { damaged = true; manager.data.theCharacter.changeHealth(-5);}
          manager.data.theCharacter.position.set(manager.data.previousPosition);
          pickedOption = true; run = true;
        }
        else if(i == 2)
        {
          if(random(10) < 1) { damaged = true; manager.data.theCharacter.changeHealth(-5);}
          manager.data.theCharacter.useItem(item);
          pickedOption = true;
        }
        else if(i == 3) 
        {
          if(manager.data.theCharacter.HP <= 0) { changeState(manager, new LoseState());       }
          else                                  { changeState(manager, manager.previousState); }
        }
      }
    }
    
    if (pickedOption && !run)
    {
      manager.data.map.tiles[(int) manager.data.theCharacter.position.x][(int) manager.data.theCharacter.position.y].clearTile();
    }
    
    return;
  }
  
  void changeState( StateManager manager, GameState newState ) { manager.setState(newState); }
  
  private void pickTrap(GameData data, char code)
  {
    if(code == '^') 
      {trapPic = data.trapPics.get("spike"); action = "jump over"; item = "rope";}
    else if(code == '~')      
      {trapPic = data.trapPics.get("snake"); action = "jump over"; item = "rat";}
    else if(code == '*') 
      {trapPic = data.trapPics.get("rock"); item = "mattock";}
    else                 
      {trapPic = data.trapPics.get("darts"); item = "antidote";}
    
    trapPic.resize(lWidth-100, lHeight-300);
  }
  
  private void pickOutcome(GameData data, char code)
  {
    if(code == '^')      {outcomePic = data.trapPics.get("spikeDone");}
    else if(code == '~') {outcomePic = data.trapPics.get("snakeDone");}
    else if(code == '*') {outcomePic = data.trapPics.get("rockDone"); }
    else                 {outcomePic = data.trapPics.get("dartsDone");}
    
    outcomePic.resize(lWidth-100, lHeight-300);
  }
}
