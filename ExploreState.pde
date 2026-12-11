class ExploreState implements GameState
{
  Button menuButton;
  boolean noClip = false;
  GhostImage ghostImage;
  ArrayList<GhostImage> ghostImages;
  
  ExploreState( GameData data )
  { 
    data.setResolution( data.ritchieWidth, data.ritchieHeight );
    push();
    data.applyScale();
    
    ghostImages = new ArrayList<GhostImage>();
    menuButton = new Button( "Menu", data.ritchieWidth-100, 60, 175, 100 );
    
    pop();
  }
  
  void update( GameData data )
  {
    //for( GhostImage ghostImage: ghostImages ) ghostImage.update();
    for( int i = 0; i < ghostImages.size(); i++ )
    {
      ghostImages.get(i).update();
      if( ghostImages.get(i).timer <= 0 )
        ghostImages.remove(i);
    }
  }
  
  void display( GameData data )
  { 
    data.setResolution( data.ritchieWidth, data.ritchieHeight );
    push();
    data.applyScale();
    
    background(0);
    noTint();
    
    data.map.display( data, int(data.charPos().x), int(data.charPos().y) );
    data.character().display( data, data.ritchieWidth/2, data.ritchieHeight/2 );
    
    menuButton.drawButton();
    
    //text( int(data.theCharacter.position.x + data.theCharacter.position.y)/20 + 1, width-50, 50 );
    
    for( GhostImage ghostImage: ghostImages ) ghostImage.display();
    
    drawHUD( data );
    
    pop();
  }
  
  void keyReact( StateManager manager, boolean pressed )
  {
    ////TESTING ONLY
    //if( pressed && key == '1' )
    //  manager.data.sfx.get("door").play();
    //if( pressed && key == '2' )
    //  manager.data.sfx.get("jiggle").play();
    //if( pressed && key == '3' )
    //  manager.data.sfx.get("lock").play();
    //if( key == '?' )
    //  manager.setState( new WinState() );
    //if( key == '/' )
    //  manager.setState( new LoseState() );
    //if( key == '+' && pressed )
    //  manager.data.theCharacter.power+=4;
    //if( key == ' ' && pressed )
    //  println( manager.data.theCharacter.position );
    //if( key == '-' && pressed )
    //  println( manager.data.theCharacter.HP-- );
    
    //Convert arrows to keys
    if( key == CODED )
    {
      if( keyCode == UP ) key = 'w';
      if( keyCode == DOWN ) key = 's';
      if( keyCode == LEFT ) key = 'a';
      if( keyCode == RIGHT ) key = 'd';
    }
    if( pressed )
    {
      if( isDirection(key) )
        attemptMove( manager, key );
      if( key == ' ' )
        checkInteractions( manager.data );
    }
    
    if( pressed && key == '!' )
      noClip = !noClip;
    if( pressed && key == '@' )
      seeTraps = !seeTraps;
    if( pressed && key == '#' )
      removeTiles = !removeTiles;
  }
  
  private void drawHUD( GameData data )
  {
    //String [] hudElements = {"sword","lockpick","rope","mattock","antidote","rat"};
    String [] hudElements = {"healthpotion","lockpick","rope","mattock","antidote","rat"};
    
    push();
    stroke(255);
    strokeWeight(5);
    rectMode(CENTER);
    imageMode(CENTER);
    textSize(data.defaultCharSize*0.75);
    textAlign(LEFT,CENTER);
    
    //Draw health and weapon power
    fill(0);
    noTint();
    push();
    translate(data.defaultCharSize*1.5,90);
    rotate(-QUARTER_PI);
    square(0,0,data.defaultCharSize*2);
    int percentSize = int( data.defaultCharSize*1.5 * ( float(data.theCharacter.HP) /data.theCharacter.maxHP ) );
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
    
    //Draw all HUD elements for items
    for( int i = 0; i < hudElements.length; i++ )
    {
      int sizeMod = i < 2 ? 5 : -5;
      //Draw Backgroud Rectangles
      fill(0);
      rect(data.defaultCharSize, 280+(i+1)*data.defaultCharSize*1.5, data.defaultCharSize*1.2+sizeMod, data.defaultCharSize*1.2+sizeMod, 10);
      //Draw item type
      if( !data.theCharacter.hasItem(hudElements[i]) )
        tint(200,75);
      else noTint();
      image( data.mapImages.get(hudElements[i]), data.defaultCharSize, 280+(i+1)*data.defaultCharSize*1.5, data.defaultCharSize+sizeMod, data.defaultCharSize+sizeMod);
      
      //Print Quantities
      fill(200);
      text(": " + data.theCharacter.item.get(hudElements[i]), data.defaultCharSize*1.75, 280+(i+1)*data.defaultCharSize*1.5);
    }
    
    if( dist( mouseX, mouseY, data.defaultCharSize*1.5, 90 ) < 100 )
    {
      noTint();
      textAlign(CENTER,CENTER);
      textSize(data.defaultCharSize);
      text( data.theCharacter.HP, data.defaultCharSize*1.5, 90 );
    }
    if( dist( mouseX, mouseY, data.defaultCharSize*1.5, 240 ) < 100 )
    {
      noTint();
      textAlign(CENTER,CENTER);
      textSize(data.defaultCharSize*1.5);
      text( data.theCharacter.power, data.defaultCharSize*1.5, 240 );
    }
    
    pop();
  }
  
  private void checkInteractions( GameData d )
  {
    int x = int(d.character().position.x);
    int y = int(d.character().position.y);
    
    for( int i = x-1; i <= x+1; i++ )
      for( int j = y-1; j <= y+1; j++ )
        if( i >= 0 && j >= 0 && i < 100 && j < 100 )  //Ignore if outside map
          if( d.map.tiles[i][j].cleared == false )  //Check if not cleared (walls and floors start cleared)
          {
            interactWith( d, x, y, i, j, d.map.tiles[i][j].code );
            if( i == x && j == y )
            {
              getLootFrom( d, d.map.tiles[i][j] );
              d.map.tiles[i][j].clearTile();
            }
            //return; //WORRIED about turning this off...
          }
  }
  
  private void getLootFrom( GameData data, Tile t )
  {
    if( t.code == '[' )
    {
      data.theCharacter.getItem("mattock");
      ghostImages.add( new GhostImage(data, "mattock", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else if( t.code == ']' )
    {
      data.theCharacter.getItem("rope");
      ghostImages.add( new GhostImage(data, "rope", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else if( t.code == '{' )
    {
      data.theCharacter.getItem("antidote");
      ghostImages.add( new GhostImage(data, "antidote", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else if( t.code == '}' )
    {
      data.theCharacter.getItem("rat");
      ghostImages.add( new GhostImage(data, "rat", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else if( t.code == '(' )
    {
      data.theCharacter.getItem("lockpick");
      ghostImages.add( new GhostImage(data, "lockpick", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else if( t.code == '!' )
    {
      data.theCharacter.getItem("healthpotion");
      ghostImages.add( new GhostImage(data, "healthpotion", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else if( t.code == ')' )
    {
      data.theCharacter.power += 4;
      ghostImages.add( new GhostImage(data, "weapon4", data.ritchieWidth/2, data.ritchieHeight/2) );
    }
    else
      return;
      
    data.sfx.get("chest").play();
  }
  
  private void interactWith( GameData d, int x, int y, int mx, int my, char code )
  {
    //change state to appropriate mini-game
    //send that game the coordiantes so it can clear the tile
    //println( code + " " + x + ":" + y + "   " + mx + ":" + my );
    
    if( code == '@'  && !d.map.tiles[mx][my].cleared )
    {   
      d.previousPosition =     new PVector( x, y );
      d.character().position = new PVector( mx, my );
      changeState( manager, new LockpickState(d) );
    }    
    
    if( code == '&'  && !d.map.tiles[mx][my].cleared )
    {   
      d.previousPosition =     new PVector( x, y );
      d.character().position = new PVector( mx, my );
      changeState( manager, new TalkingState(d) );
    }
      
    //if( code == '[' && x == mx && y == my )
    //  println("FOUND LOCKPICK");
    //if( code == ']' && x == mx && y == my )
    //  println("FOUND OTHER THING I GUESS");
  }
  
  private boolean isDirection( char c )
  {
    return c == 'a' || c == 's' || c == 'd' || c == 'w';
  }
  
  private void attemptMove( StateManager manager, char dir )
  {
    PVector destPos = new PVector(manager.data.charPos().x,manager.data.charPos().y);
    if( dir == 'a' ) destPos.x--;
    if( dir == 'd' ) destPos.x++;
    if( dir == 'w' ) destPos.y--;
    if( dir == 's' ) destPos.y++;
    
    if( manager.data.map.tiles[int(destPos.x)][int(destPos.y)].pathable() || noClip )
    {
      if( manager.data.map.tiles[int(destPos.x)][int(destPos.y)].isButton() )
      {
        manager.data.map.openMatchingDoor( manager.data, destPos );
      }
      
      if( manager.data.map.tiles[int(destPos.x)][int(destPos.y)].isTrap() )
      {
        manager.data.previousPosition = new PVector( manager.data.character().position.x, manager.data.character().position.y );
        manager.data.character().position = destPos;
        manager.data.trapType = manager.data.map.tiles[int(destPos.x)][int(destPos.y)].code;
        changeState( manager, new TrapState(manager.data, manager.data.trapType) );
      }
      else if( manager.data.map.tiles[int(destPos.x)][int(destPos.y)].isMonster() )
      {
        manager.data.previousPosition = new PVector( manager.data.character().position.x, manager.data.character().position.y );
        manager.data.character().position = destPos;
        changeState( manager, new BattleState(manager.data) );
      }
      else
      {
        manager.data.character().position = destPos;
        shiftGhostImages( manager.data, dir );
      }
    }
  }
  
  private void shiftGhostImages( GameData data, char dir )
  {
    int dX = 0, dY = 0;
    if( dir == 'a' ) dX = data.defaultCharSize;
    if( dir == 'd' ) dX = -data.defaultCharSize;
    if( dir == 'w' ) dY = data.defaultCharSize;
    if( dir == 's' ) dY = -data.defaultCharSize;
    
    for( GhostImage g: ghostImages )
      g.adjust( dX, dY );
  }
  
  void mouseReact( StateManager manager, boolean pressed )
  {
    if( menuButton.isButtonUsed(pressed, manager.data.mX(), manager.data.mY() ) )
      manager.setState( new MenuState( manager.data ) );
      
    //Use health potion
    if( pressed && manager.data.theCharacter.HP < manager.data.theCharacter.maxHP && (dist(manager.data.defaultCharSize,375,mouseX,mouseY) < manager.data.defaultCharSize-5 || dist(manager.data.defaultCharSize*1.5,90,mouseX,mouseY) < manager.data.defaultCharSize*1.5 ) )
    {
      if( manager.data.theCharacter.hasItem("healthpotion") )
      {
        manager.data.theCharacter.useItem("healthpotion");
        manager.data.theCharacter.HP = manager.data.theCharacter.maxHP;
        manager.data.sfx.get("gulp").play(); //Gave strange issues previously
      }
    }
  }
  
  void changeState( StateManager manager, GameState newState ){manager.setState( newState );}
  
  //*****************************//
  //** Temporary Fading Images **//
  //*****************************//
  class GhostImage
  {
    PImage image;
    float xPos, yPos;
    int timer;
    
    GhostImage( GameData data, String type, float x, float y )
    {
      image = data.mapImages.get(type);
      xPos = x;
      yPos = y;
      timer = 500;
    }
    
    public void display()
    {
      push();
      tint(255,timer);
      image(image,xPos,yPos);
      pop();
    }
    
    public void adjust( int x, int y )
    {
      xPos += x;
      yPos += y;
    }
    
    public void update()
    {
      timer-=15;
      yPos-=2;
    }
  }
}
