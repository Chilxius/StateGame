class Tile
{
  //TESTING
  char code;
  color tileColor;
  PImage tileImage, clearedImage;
  boolean pathable;
  boolean cleared; //door opened, boss fought, button pushed, etc.
  
  //Tile type determined by character in map string
  Tile( char c, HashMap<String,PImage> images )
  {
    code = c;
    if( c == '#' ) //WALL
    {
      tileColor = color(0,0,0,0);
      tileImage = clearedImage = images.get("stone wall");
      cleared = true;
      pathable = false;
    }
    else if( c == '@' ) //DOOR
    {
      tileColor = color(100);
      cleared = false;
      tileImage = images.get("door");
      clearedImage = images.get("door frame");
      pathable = false;
    }
    else if( c >= 65 && c <= 90 ) //PORTCULLIS
    {
      tileColor = color(100);
      tileImage = images.get("portcullis");
      clearedImage = images.get("door frame");
      pathable = false;
    }
    else if( c >= 97 && c <= 122 ) //***BUTTONS***
    {
      tileColor = color(100);
      if( c == 97 )
      {
        tileImage = images.get("red button");
        clearedImage = images.get("pushed red button");
      }
      else if( c == 98 )
      {
        tileImage = images.get("yellow button");
        clearedImage = images.get("pushed yellow button");
      }
      else if( c == 99 )
      {
        tileImage = images.get("green button");
        clearedImage = images.get("pushed green button");
      }
      else if( c == 100 )
      {
        tileImage = images.get("blue button");
        clearedImage = images.get("pushed blue button");
      }
      else if( c == 101 )
      {
        tileImage = images.get("purple button");
        clearedImage = images.get("pushed purple button");
      }
      else if( c < 116 )
      {
        tileImage = images.get("wood button");
        clearedImage = images.get("pushed wood button");
      }
      else
      {
        tileImage = images.get("stone button");
        clearedImage = images.get("pushed stone button");
      }
      pathable = true;
    }
    else if( c == '[' || c == ']' || c == '{' || c == '}' || c == '(' || c == '!' ) //CHESTS
    {
      tileColor = color(100);
      tileImage = images.get("chest");
      clearedImage = images.get("open chest");
      pathable = true;
      cleared = false;
    }
    else if( c == ')' ) //GOLD CHEST
    {
      tileColor = color(100);
      tileImage = images.get("gold chest");
      clearedImage = images.get("open gold chest");
      pathable = true;
      cleared = false;
    }
    else if( c == '~' || c == '^' || c == '=' || c == '*' ) //TRAPS
    {
      tileColor = color(100);
      tileImage = images.get("hole");
      clearedImage = images.get("empty");
      pathable = true;
      cleared = false;
    }
    else if( c == '&' ) //RIDDLE
    {
      tileColor = color(100);
      tileImage = images.get("sphinx");
      clearedImage = images.get("empty");
      pathable = false;
      cleared = false;
    }
    else //BASE FLOOR
    {
      tileColor = color(100);
      pathable = true;
      cleared = true;
    }
  }
  
  public void placeSphinx( HashMap<String,PImage> images )
  {
    code = '&';
    tileColor = color(100);
    tileImage = images.get("sphinx");
    clearedImage = images.get("empty");
    pathable = false;
    cleared = false;
  }
  
  //Draws tile on specific location
  public void display( int x, int y )
  {
    stroke(255);
    fill( tileColor );
    rect( x, y, 64, 64 );
    if( tileImage != null )
    {
      noTint();
      if( cleared )
        image(clearedImage,x,y,64,64);
      else
        image(tileImage,x,y,64,64);
    }
    //text( code, x, y );
  }
  
  public void clearTile()
  {
    cleared = true;
    pathable = true;
  }
  
  public boolean isButton()
  {
    return code >= 97 && code <= 122;
  }
  
  public boolean isTrap()
  {
    if( cleared ) return false;
    
    if( code == '~' ) return true;
    if( code == '^' ) return true;
    if( code == '*' ) return true;
    if( code == '=' ) return true;
    
    return false;
  }
  
  public boolean pathable()
  {
    return pathable;
  }
}
