class TalkingState implements GameState
{
  boolean solved = false, tried = false;
  String guess = "";
  String question;
  PImage bgPic;
  NPC npc;
  
  TalkingState( GameData data ) 
  {
    npc = data.map.riddles.get(data.theCharacter.position);
    bgPic = data.trapPics.get("sphinx");
    question = npc.question;
  }
  
  void update( GameData data ) {}
  
  void display( GameData data ) 
  {
     background(#1c1f1c);
     
     data.setResolution( data.lilWidth, data.lilHeight ); push(); data.applyScale();
     
     imageMode(CENTER);
     //bgPic.resize(data.lilWidth - 100, 100);
     image(bgPic, data.lilWidth/2, data.lilHeight - 300);
     
     fill(255);
     rectMode(CENTER);
     //rect(data.lilWidth/2, data.lilHeight/2, data.lilWidth - 100, data.lilHeight - 100); //scene
     rect(data.lilWidth/2, data.lilHeight - 300, data.lilWidth - 100, 100); //Quest
     rect(data.lilWidth/2, data.lilHeight - 150, data.lilWidth - 100, 200); //GUess
     
     fill(0); textAlign(LEFT, TOP); textSize(30);
     text("Question: ", 85, data.lilHeight - 330); 
     
     rectMode(CORNER);
     text(question, 225, data.lilHeight - 330, data.lilWidth - 285, 90);
     text(guess, 105, data.lilHeight - 165);
     rect(108 + textWidth(guess), data.lilHeight - 165, 2, 30); //Typer
     
     if(tried)
     {
       textAlign(CENTER, CENTER);
       if(solved) { text("CORRECT", data.lilWidth/2, data.lilHeight/2); }
       else       { text("INCORRECT", data.lilWidth/2, data.lilHeight/2); }
     }
     
     pop();
  }
  
  void keyReact( StateManager manager, boolean pressed ) 
  {
    if(pressed)
    {
      if(key == BACKSPACE && guess.length() != 0)
      {
        guess = guess.substring(0, guess.length() - 1);
      }
      else if(key == ENTER)
      {
        if(!tried)
        {
          if( npc.answerCorrect(guess) ) {solved = true; tried = true;}
          else                           {solved = false; tried = true;}
        }
        else 
        {
          if(solved) { manager.data.map.tiles[(int) manager.data.theCharacter.position.x][(int) manager.data.theCharacter.position.y].clearTile(); }
          manager.data.theCharacter.position = manager.data.previousPosition;
          changeState(manager, manager.previousState);
        }
      }
      else if (key != CODED) 
      {
        if (isLetter(key) || key == ' ')
        {
          guess += key;
        }
      }
    }
  }
  
  void mouseReact( StateManager manager, boolean pressed ) {}
  
  void changeState( StateManager manager, GameState newState ) { manager.setState(newState); }
  
  boolean isLetter(char k)
  {
    return (k >= 'a' && k <= 'z') || (k >= 'A' && k <= 'Z');
  }
}
