class LockpickState implements GameState
{
  Button backButton;
  Button lockpickButton;
  Bar bar;
  LockPick lockpick;
  int exitLockpick = millis() + 1000;

  LockpickState( GameData data )
  {
    data.setResolution(data.cartWidth, data.cartHeight);
    push();
    data.applyScale();

    image(data.bigDoor, data.cartWidth/2, data.cartHeight/2);
    image(data.keyhole, data.cartWidth/2, data.cartHeight/2);

    bar = new Bar();
    lockpick = new LockPick();

    backButton = new Button("Back", data.cartWidth/10, data.cartHeight/10, 150, 100);
    lockpickButton = new Button("Lockpick " + manager.data.theCharacter.item.get("lockpick"), data.cartWidth-100, data.cartHeight/2, 120,100);

    pop();
  }

  void update(GameData data)
  {
    if(bar.percentComplete < bar.goal)
    {
      bar.update(data);
      lockpick.update();
    }
    else
    {
      if(millis() > exitLockpick)
      {
        changeState(manager, manager.previousState);
      }
    }
  }
  void display(GameData data)
  {
    data.setResolution( data.cartWidth, data.cartHeight );
    push();
    data.applyScale();

    imageMode(CENTER);
    rectMode(CENTER);
    noStroke();
    fill(#FFFFFF);
    rect(data.cartWidth/2, data.cartHeight/2, 50, 550);
    bar.display(data);
    noFill();
    strokeWeight(4);
    stroke(#A5A9B4);
    rect(data.cartWidth/2, data.cartHeight/2, 50, 550);
    lockpick.display(data);

    noStroke();
    backButton.drawButton();
    lockpickButton.drawButton();

    pop();
  }
  void keyReact(StateManager manager, boolean pressed)
  {
    if (key == ' ')
      lockpick.goUp = pressed;
  }
  void mouseReact(StateManager manager, boolean pressed)
  {
    if (backButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY() ))
    {
      manager.data.theCharacter.setPosition(manager.data.previousPosition);
      changeState(manager, manager.previousState);
    }
    if (lockpickButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
    {
      if(manager.data.theCharacter.hasItem("lockpick"))
        manager.data.theCharacter.useItem("lockpick");
    }
      
  }

  void changeState(StateManager manager, GameState newState)
  {
    manager.setState(newState);
  }






  class Bar
  {
    float yPos = 450;
    int difficulty = (manager.data.dangerLevel()/2)+1;
    float barSize = 80-(difficulty*2);
    float targetNode = random(175, 725);
    float spd = 0;
    float acc = 0.05*difficulty;
    float friction = 0.96;
    float percentComplete = 0;
    int nextTick = millis() + 50 *difficulty;
    int nextChange = millis() +200;
    float barrier = barSize/2;
    int goal = 100;

    void display(GameData data)
    {
      //TESTING ONLY
      background(0);
      fill(255);
      text( percentComplete, 50, 300 );
      text( "Increase: " + (2), 50, 400 );
      text( "Decrease: " + ((1*difficulty)), 50, 500 );
      
      rectMode(CENTER);
      fill(255 - percentComplete*2.56, percentComplete*2.56, 0);
      noStroke();
      rect(data.cartWidth/2, yPos, 50, 60);
    }
    void update(GameData data)
    {
      if (millis() > nextTick)
      {
        nextTick += 50*difficulty;
        if( lockpick.yPos <= yPos+barrier && lockpick.yPos >= yPos-barrier)
        {
          percentComplete = min(percentComplete+2, 100);
          if(percentComplete >= goal)
          {
            data.sfx.get("lock").play();
            exitLockpick = millis() + 1000;
            manager.data.map.tiles[(int)manager.data.charPos().x][(int)manager.data.charPos().y].clearTile();
            manager.data.theCharacter.setPosition(manager.data.previousPosition);
          }
        }
        else
        {
          percentComplete = max(percentComplete-(1*difficulty), 0);
        }
        
      }
      if (millis() > nextChange)
      {
        nextChange = millis() + 2000;
        targetNode = random(175+(barrier), 725-(barrier));
      }
      if (targetNode > yPos)
        spd += acc;
      else
        spd -= acc;

      spd *= friction;
      yPos += spd;
      if (yPos < 175+barrier)
      {
        yPos = 175+barrier;
        spd = spd - 2*spd;
      }
      if (yPos > 725-barrier)
      {
        yPos = 725-barrier;
        spd = spd - 2*spd;
      }
    }
  }





  class LockPick
  {
    float yPos = 450;
    float spd = 0;
    float acc = 0.14;
    float friction = 0.97;
    boolean goUp = false;

    void update()
    {
      if (yPos < 195)
      {
        yPos = 195;
        spd = 0;
      }
      if (yPos > 710)
      {
        yPos = 710;
        spd = 0;
      }
      if (goUp)
      {
        spd -= acc;
      }
      else
        spd += acc;
      spd *= friction;
      yPos += spd;
    }
    void display(GameData data)
    {
      noFill();
      noStroke();
      image(data.lockPick, data.cartWidth/2, yPos);
    }
  }
}
