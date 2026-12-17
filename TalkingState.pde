class TalkingState implements GameState
{
  private boolean solved = false, tried = false;
  private String question, guess = "";
  private PImage bgPic;
  private NPC npc;
  
  TalkingState( GameData data ) 
  {
    npc = data.map.riddles.get(data.theCharacter.position);
    bgPic = data.trapPics.get("sphinx");
    question = npc.question;
    
    bgPic.resize(data.lilWidth - 100, data.lilHeight + 160);
  }
  
  void update( GameData data ) {}
  
  void display( GameData data ) 
  {
     background(#292e28);
     
     data.setResolution( data.lilWidth, data.lilHeight ); push(); data.applyScale();
     
     imageMode(CENTER);
     image(bgPic, data.lilWidth/2, data.lilHeight/2 - 150);
     
     rectMode(CENTER); noFill(); stroke(#a1957f); strokeWeight(10);
     rect(data.lilWidth/2, data.lilHeight/2 - 150, data.lilWidth - 100, data.lilHeight/2 + 85);
     
     fill(#E7DECD);
     rect(data.lilWidth/2, data.lilHeight - 300, data.lilWidth - 100, 100); //Quest
     rect(data.lilWidth/2, data.lilHeight - 150, data.lilWidth - 100, 200); //GUess
     
     textAlign(LEFT, TOP); rectMode(CORNER); fill(#5c5549); textSize(30);
     text("Question: ", 85, data.lilHeight - 330); 
     text(question, 225, data.lilHeight - 330, data.lilWidth - 285, 90);
     
     textSize(60); textAlign(LEFT, CENTER);
     text(guess, 85, data.lilHeight - 150);
     
     if (millis() % 1000 < 500) 
     {
       fill(#E7DECD); strokeWeight(2);
       rect(90 + textWidth(guess), data.lilHeight - 178, 3, 50); // Typer
     }
     
     if(tried)
     {
       textAlign(CENTER, CENTER); fill(#E7DECD); strokeWeight(10);
       
       triangle(data.lilWidth/2 + 400, data.lilHeight/2 - 250, data.lilWidth/2 + 460, data.lilHeight/2 - 220, data.lilWidth/2 + 390, data.lilHeight/2 - 200);
       ellipse(data.lilWidth/2 + 525, data.lilHeight/2 - 300, 300, 200);
       
       noStroke();
       triangle(data.lilWidth/2 + 400, data.lilHeight/2 - 250, data.lilWidth/2 + 460, data.lilHeight/2 - 220, data.lilWidth/2 + 390, data.lilHeight/2 - 200);
       ellipse(data.lilWidth/2 + 525, data.lilHeight/2 - 300, 300, 200);
       
       textSize(50); fill(#a1957f); strokeWeight(2);
       
       if (millis() % 800 < 500) { fill(#5c5549); strokeWeight(2); }
       
       if(solved) { text("CORRECT", data.lilWidth/2 + 525, data.lilHeight/2 - 300); }
       else       { text("INCORRECT", data.lilWidth/2 + 525, data.lilHeight/2 - 300); }
     }
     
     pop();
  }
  
  void keyReact( StateManager manager, boolean pressed ) 
  {
    if(pressed)
    {
      if(key == ENTER)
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
      if(!tried)
      {
        if(key == BACKSPACE && guess.length() != 0)
        {
          guess = guess.substring(0, guess.length() - 1);
        }
        if(!(guess.length() >= 59))
        {
          if (key != CODED) 
          {
            if (isLetter(key) || key == ' ') { guess += key; }
          }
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
