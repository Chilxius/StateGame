class TrapState implements GameState
{
  //Notes:
  //Options are Attempt to jump over/Avoid, Attempt to run away, Attempt to use item
  //Outcomes are Successed or Failed to traverse the trap (Failed meaning you got damaged)
  ArrayList<Button> buttons = new ArrayList<Button>();
  
  boolean pickedOption = false; //Check for picked a option and clear the trap if so
  boolean damaged = false; //Check damage for outcome screen
  boolean noItem = false; //Check to make the third button unuseable
  boolean run = false; //Check for picked second option and trap won't be cleared if so
  
  //For knowing what item is used and what trap is active
  String item;
  String trap;
  
  //Clarity Variables
  String action = "avoid";
  int lHeight, lWidth;
  PImage trapPic;
  
  TrapState(GameData data, char code)
  {
    lWidth = data.lilWidth; lHeight = data.lilHeight; //Grabbing the height and width is easier
    pickTrap(data, code); //Picks the trap based off the code of the tile
    
    //All the buttons for both screens. Trap screen and after action screen.
    buttons.add(new Button("Attempt to " + action, 289, lHeight - 154, (lWidth - 100)/3, 190));
    buttons.add(new Button("Attempt to run away", 768, lHeight - 154, (lWidth - 100)/3, 190));
    buttons.add(new Button("Attempt to use " + item, 1248, lHeight - 154, (lWidth - 100)/3, 190));
    buttons.add(new Button("Continue", data.lilWidth / 2, lHeight - 100, 300, 100));
    
    //Needed to disable the item use button if there are no items to use
    if(!(data.theCharacter.hasItem(item))) {noItem = true; buttons.get(2).tintButton();}
  }
  
  void update(GameData data) {}
  
  void display( GameData data ) 
  {
    background(#1c1f1c);
    
    data.setResolution( data.lilWidth, data.lilHeight );
    push();
    data.applyScale();
    
    //Picks which screen based off if there was a picked option or not
    if(!pickedOption)
    {
      for(int i = 0; i < buttons.size() - 1; i++) { buttons.get(i).drawButton(); }
    
      fill(#545C52);
      stroke(#545C52);
      rectMode(CENTER);
      image(trapPic, lWidth/2, lHeight/2 - 100);
    }
    else
    {
      buttons.get(buttons.size() - 1).drawButton();
      textAlign(CENTER, CENTER);
      textSize(50);
      fill(255);
      if(damaged)
      {
        text("You slipped up and you took Five damaged", lWidth/2, lHeight/2);
      }
      else
      {
        if(!run)
          { text("You successfully passed the trap!", lWidth/2, lHeight/2); }
        else
          { text("You successfully ran away from the trap!", lWidth/2, lHeight/2); }
      }
    }
    
    pop();
  }
  
  void keyReact( StateManager manager, boolean pressed ) {}
  
  void mouseReact( StateManager manager, boolean pressed ) 
  {
    for(int i = 0; i < buttons.size(); i++)
    {
      //Ensures the use item button can't be used when you have zero items
      if(i == 2 && noItem) { continue; }
      
      //Ensures the continue button doesn't get click too early
      if(i == 3 && !pickedOption) { return; }
        
      //Ensures the other buttons doesn't get click later
      if(pickedOption) { i = 3; }
      
      Button b = buttons.get(i);
      if(b.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
      {
        if(i == 0)
        {
          if(random(10) < 1) { damaged = true; manager.data.theCharacter.changeHealth(-5);}
          pickedOption = true; 
        }
        else if(i == 1)
        {
          if(random(10) < 1) { damaged = true; manager.data.theCharacter.changeHealth(-5);}
          manager.data.theCharacter.position.set(manager.data.previousPosition);
          pickedOption = true;
          run = true;
        }
        else if(i == 2)
        {
          if(random(10) < 1) { damaged = true; manager.data.theCharacter.changeHealth(-5);}
          manager.data.theCharacter.useItem(item);
          pickedOption = true;
        }
        else if(i == 3)
          changeState(manager, manager.previousState);
      }
    }
    
    if (pickedOption && !run)
    {
      manager.data.map.tiles[(int) manager.data.theCharacter.position.x][(int) manager.data.theCharacter.position.y].clearTile();
    }
    
    return;
  }
  
  void changeState( StateManager manager, GameState newState ) { manager.setState(newState); }
  
  void pickTrap(GameData data, char code)
  {
    if(code == '^') 
      {trapPic = data.trapPics.get("spike"); action = "jump over"; item = "rope"; trap = "spike";}
    else if(code == '~')      
      {trapPic = data.trapPics.get("snake"); action = "jump over"; item = "rat"; trap = "snake";}
    else if(code == '*') 
      {trapPic = data.trapPics.get("rock"); item = "mattock"; trap = "rock";}
    else                 
      {trapPic = data.trapPics.get("darts"); item = "antidote"; trap = "darts";}
    
    trapPic.resize(lWidth-100, lHeight-300);
  }
}
