class LoseState implements GameState
{
  Button quitButton;
  PVector ratPos;
  PVector ratSpd;
  ArrayList<String> taunts = new ArrayList<String>();
  String [] answers = {"SPATULA", "HANDSOME RAT", "PINECONE", "THUMB", "UPSIDE DOWN", "PORRIDGE", "PLEASE", "CHEESE", "MOO"};
  String [] buttonText = {"He wins.","He always wins.","I surrender.","Fat Rat is\nthe best.","Fat Rat is\nso handsome.","[LOSER BUTTON]", "Rage quit.","Ratz rool,\nhumanz drool.","Click here to\nwin the game!","Click me! Do it!\nI dare you, coward!","DESTROY\nUNIVERSE","I'M NOT WORTHY\nI'M NOT WORTHY"};
    
  int currentTaunt = int(random(10));

  LoseState()
  {
    quitButton = new Button( buttonText[int(random(buttonText.length))], random(width), random(height), 200, 125 );
    ratPos = new PVector( random(width), random(height) );
    ratSpd = new PVector( random(-5, 5), random(-5, 5) );

    taunts.add( "Loser!" );
    taunts.add( "Fat Rat always wins!" );
    taunts.add( "Welcome to your doom!" );
    taunts.add( "Final Score:\nNegative a billion!" );
    taunts.add( "Puzzles too hard for your human brain?" );
    taunts.add( "If you fall into fifty spike traps,\nyou get an achievement!\nTry it!" );
    taunts.add( "Your loser." );
    taunts.add( "I win!" );
    taunts.add( "Did you find the secret potion\nof invincibility?" );
    taunts.add( "You lost to that?\nHow embarrasing..." );
    taunts.add( "Aww, and I prepared a\nwine and cheese tasting\njust for you." );
    taunts.add( "To unlock infinite power mode, walk five squares to the right. Then,\npress the 'Y' key four times, followed by the '7' key. Once you hear a\nbell sound, you have two seconds to type the following code: \n\"Seven seaguls sing sixty songs surrounding sumptuous summertime sundries sweetly.\"\nAfter this, a single wall block will become pathable. Walk\nthrough it to find the orange button. Pressing this will restart the game, but\nthe fourteenth monster you fight will be Hazel the Game Master.\nLet him defeat you and you will enter the negative zone.\nFor this next step, it is vital that you do the following exactly.\nFailure to do so could corrupt your save data and or worse if you are using an older computer.\nDo not forget that, no matter what you do, Fat Rat always wins and you can't stop him.\nType the word \"cheese\" as politely as you can, then turn around three times.\nNote that if there is a full moon, you must perform these steps in reverse." );
    taunts.add( "I win! I win! I win!" );
    taunts.add( "Cheese was never an option." );
    taunts.add( "I am the rat king!" );
    taunts.add( "Ha ha ha!" );
    taunts.add( "Sorry, we don't have an extra-easy mode." );
    taunts.add( "That was easier than I thought." );
    taunts.add( "Having trouble?\nGood." );
    taunts.add( "The answer to the sphinx's riddle is: " + answers[int(random(answers.length))] );
  }

  void update( GameData data )
  {
    ratPos.x += ratSpd.x;
    ratPos.y += ratSpd.y;
    if ( ratPos.x > data.ritchieWidth || ratPos.x < 0 )
    {
      ratSpd.x *= -1;
      currentTaunt = int(random(taunts.size()));
    }
    if ( ratPos.y > data.ritchieHeight || ratPos.y < 0 )
    {
      ratSpd.y *= -1;
      currentTaunt = int(random(taunts.size()));
    }
  }

  void display( GameData data )
  {
    data.setResolution( data.ritchieWidth, data.ritchieHeight );
    push();
    data.applyScale();

    background(150, 0, 50);
    quitButton.drawButton();
    textAlign(CENTER, CENTER);
    textSize(75);
    fill(255);
    text(taunts.get(currentTaunt), data.ritchieWidth/2, data.ritchieHeight/2);
    //text(taunts.get(11), data.ritchieWidth/2, data.ritchieHeight/2);
    image( data.introPic, ratPos.x, ratPos.y );

    pop();
  }
  
  void keyReact( StateManager manager, boolean pressed ) {}
  void mouseReact( StateManager manager, boolean pressed )
  {
    if ( quitButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY() ) )
      exit();
  }

  void changeState( StateManager manager, GameState newState ) {}
}
