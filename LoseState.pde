class LoseState implements GameState
{
  PVector ratPos;
  PVector ratSpd;
  
  LoseState()
  {
    ratPos = new PVector( random(width), random(height) );
    ratSpd = new PVector( random(-5,5), random(-5,5) );
  }
  
  void update( GameData data )
  {
    ratPos.x += ratSpd.x;
    ratPos.y += ratSpd.y;
    if( ratPos.x > width || ratPos.x < 0 )
      ratSpd.x *= -1;
    if( ratPos.y > height || ratPos.y < 0 )
      ratSpd.y *= -1;
  }
  
  void display( GameData data )
  {
    data.setResolution( data.ritchieWidth, data.ritchieHeight );
    push();
    data.applyScale();
    
    background(150,0,50);
    text("Your Loser", width/2, height/2);
    image( data.introPic, ratPos.x, ratPos.y );
    
    pop();
  }
  void keyReact( StateManager manager, boolean pressed ){}
  void mouseReact( StateManager manager, boolean pressed ){}
  
  void changeState( StateManager manager, GameState newState ){}
}
