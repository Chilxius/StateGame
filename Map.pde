class Map
{
  MapData mapData;
  Tile tiles[][] = new Tile[100][100];
  HashMap<PVector,NPC> riddles = new HashMap<PVector,NPC>();
  HashMap<PVector,Monster> monsters = new HashMap<PVector,Monster>();
  
  Map( HashMap<String,PImage> images )
  {
    mapData = new MapData();
    
    String tileData = mapData.mapString;
    
    for( int i = 0; i < 100; i++ )
      for( int j = 0; j < 100; j++ )
        tiles[j][i] = new Tile( tileData.charAt(i*100+j), images );
        
    for( String s: mapData.npcs )
    {
      String [] parts = s.split("\\|");
      addNPC( images, int(parts[0]), int(parts[1]), parts[2], parts[3] );
    }
  }
  
  public void addNPC( HashMap<String,PImage> images, int x, int y, String q, String a)
  {
    println( x + " " + y + " " + q + " " + a );
    riddles.put( new PVector(x,y), new NPC( q, a ) );
    tiles[x][y].placeSphinx( images );
  }
  
  public void display(GameData data, int x, int y)
  { 
    //data.setResolution( data.ritchieWidth, data.ritchieHeight );
    push();
    //data.applyScale();
    
    rectMode(CENTER);
    imageMode(CENTER);
    for( int i = 0; i < tiles.length; i++ )
      for( int j = 0; j < tiles[0].length; j++ )
        tiles[i][j].display(data.ritchieWidth/2+i*64-x*64,data.ritchieHeight/2+j*64-y*64);
        
    pop();
  }
  
  public void openMatchingDoor( GameData data, PVector pos )
  {
    char clearCode = char(int(tiles[int(pos.x)][int(pos.y)].code) - 32);
    for( int i = 0; i < 100; i++ )
      for( int j = 0; j < 100; j++ )
        if( tiles[i][j].code == clearCode )
        {
          if( tiles[i][j].cleared ) //keep from clicking already pressed buttons
            continue;
          tiles[i][j].clearTile();
          tiles[int(pos.x)][int(pos.y)].clearTile();
          data.sfx.get("button").play();
          //return; //only triggers one
        }
  }
}
