class TalkingState implements GameState
{
  String guess = "";
  PImage bgPic;
  //NPC npc;
  
  TalkingState( GameData data ) {}
  
  void update( GameData data ) {}
  
  void display( GameData data ) 
  {
     background(#1c1f1c);
     
     data.setResolution( data.lilWidth, data.lilHeight ); push(); data.applyScale();
     
     rectMode(CENTER);
     
     rect(data.lilWidth/2, data.lilHeight/2, data.lilWidth - 100, data.lilHeight - 100); //scene
     rect(data.lilWidth/2, data.lilHeight - 300, data.lilWidth - 100, 100); //Quest
     rect(data.lilWidth/2, data.lilHeight - 150, data.lilWidth - 100, 200); //GUess
     
     fill(0); textAlign(LEFT, CENTER); textSize(30);
     text("Question: ", 140, data.lilHeight - 300);
     text("I am brown and sticky. What am I?", data.lilWidth/2 - 330, data.lilHeight - 300);
     text(guess, 105, data.lilHeight - 150);
     
     fill(255);
     rect(108 + textWidth(guess), data.lilHeight - 150, 2, 30); //Typer
     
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
        //Check if its the right answer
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
  
  void changeState( StateManager manager, GameState newState ) {}
  
  boolean isLetter(char k)
  {
    return (k >= 'a' && k <= 'z') || (k >= 'A' && k <= 'Z');
  }
}
