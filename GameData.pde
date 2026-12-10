class GameData
{
  private PImage hairStyles[] = new PImage[8];
  private PImage clothStyles[] = new PImage[8];
  private PImage faceStyles[] = new PImage[8];
  private PImage browns, skin;
  
  PImage introPic, menuPic;
  PImage stagePic, bigDoor, keyhole, lockPick, rope;
  PImage errorPic;
  
  HashMap<String,PImage> creditPics = new HashMap<String,PImage>();
  HashMap<String,PImage> trapPics = new HashMap<String,PImage>();
  //HashMap<String,PImage> itemPics = new HashMap<String,PImage>();
  HashMap<String,PImage> monsterPics = new HashMap<String,PImage>();
  
  //HashMap helps to organize the images, and allows them to be
  // passed to Map() while the GameData and StateManager do not
  // yet exist.
  //All images added to mapImages should use lower-case, spaced
  // names for the keys: "stone wall", "door"
  HashMap<String,PImage> mapImages = new HashMap<String,PImage>();
  
  private Character theCharacter;
  int defaultCharSize = 64;
  
  private Map map;
  //Navigation data (could be assumed by character)
  //private int mapX, mapY;
  
  //Temp logic for traps
  char trapType = ' ';
  PVector previousPosition; //For 'backing up'
  
  //Data for monsters, organized by difficulty level
  HashMap<Integer,ArrayList<Monster>> monsterList;
  
  //Data for sounds
  HashMap<String,SoundFile> sfx = new HashMap<String,SoundFile>();
  
  
  GameData( PApplet applet )
  {
    loadImages();
    loadSounds(applet);
    
    theCharacter = new Character();     //Creates character, which is shared across all states
    monsterList = dao.getMonsterData( monsterPics ); //Uses the DAO to load monster data from file

    map = new Map(mapImages,monsterList);
  }
  
  public Character character()
  {
    return theCharacter;
  }
  
  private void loadImages()
  {
    for( int i = 0; i < 8; i++ )
    {
      hairStyles[i] = loadImage( "hair"+i+".png" );
      faceStyles[i] = loadImage( "face"+i+".png" );
      clothStyles[i] = loadImage( "cloth"+i+".png" );
    }
    browns = loadImage( "browns.png" );
    skin = loadImage( "skin.png" );
    
    errorPic = loadImage("error.png"); errorPic.resize(200,0);
    
    //Map images
    mapImages.put( "stone wall",   loadImage( "wall.png" ) );
    mapImages.put( "tile",         loadImage( "tile2.png" ) );
    mapImages.put( "door",         loadImage( "doorLocked.png" ) );
    mapImages.put( "water",        loadImage( "water.png" ) );
    mapImages.put( "sealed door",  loadImage( "doorSealed.png" ) );
    mapImages.put( "red door",     loadImage( "redDoor.png" ) );
    mapImages.put( "yellow door",  loadImage( "yellowDoor.png" ) );
    mapImages.put( "green door",   loadImage( "greenDoor.png" ) );
    mapImages.put( "blue door",    loadImage( "blueDoor.png" ) );
    mapImages.put( "purple door",  loadImage( "purpleDoor.png" ) );
    mapImages.put( "door frame",   loadImage( "doorOpen.png" ) );
    mapImages.put( "wood open",    loadImage( "woodOpen.png" ) );
    mapImages.put( "gold frame",   loadImage( "goldFrame.png" ) );
    mapImages.put( "stone button", loadImage( "buttonStone.png" ) );
    mapImages.put( "pushed stone button", loadImage( "buttonStonePressed.png" ) );
    mapImages.put( "wood button", loadImage( "buttonWood.png" ) );
    mapImages.put( "pushed wood button", loadImage( "buttonWoodPressed.png" ) );
    mapImages.put( "red button", loadImage( "buttonRed.png" ) );
    mapImages.put( "pushed red button", loadImage( "buttonRedPressed.png" ) );
    mapImages.put( "yellow button", loadImage( "buttonYellow.png" ) );
    mapImages.put( "pushed yellow button", loadImage( "buttonYellowPressed.png" ) );
    mapImages.put( "green button", loadImage( "buttonGreen.png" ) );
    mapImages.put( "pushed green button", loadImage( "buttonGreenPressed.png" ) );
    mapImages.put( "blue button", loadImage( "buttonBlue.png" ) );
    mapImages.put( "pushed blue button", loadImage( "buttonBluePressed.png" ) );
    mapImages.put( "purple button", loadImage( "buttonPurple.png" ) );
    mapImages.put( "pushed purple button", loadImage( "buttonPurplePressed.png" ) );
    mapImages.put( "portcullis", loadImage( "portcullis.png" ) );
    mapImages.put( "open portcullis", loadImage( "portcullisOpen.png" ) );
    mapImages.put( "wood portcullis", loadImage( "portcullisWood.png" ) );
    mapImages.put( "chest", loadImage( "chestSilver.png" ) );
    mapImages.put( "gold chest", loadImage( "goldChestClosed.png" ) );
    mapImages.put( "open chest", loadImage( "chestOpen.png" ) );
    mapImages.put( "open gold chest", loadImage( "goldChestOpen.png" ) );
    mapImages.put( "red chest", loadImage( "redChest.png" ) );
    mapImages.put( "open red chest", loadImage( "redChestOpen.png" ) );
    mapImages.put( "bookshelf", loadImage( "bookshelf2.png" ) );
    mapImages.put( "flower", loadImage( "flower.png" ) );
    mapImages.put( "tree", loadImage( "tree.png" ) );
    mapImages.put( "grass", loadImage( "grass.png" ) );
    mapImages.put( "hole", loadImage( "hole.png" ) );
    mapImages.put( "empty", loadImage( "empty.png" ) );
    mapImages.put( "sphinx", loadImage( "sphinx.png" ) );
    mapImages.put( "spirit", loadImage( "spirit.png" ) );
    //HUD images
    mapImages.put( "lockpick", loadImage( "pickBrass.png" ) );    mapImages.get("lockpick").resize(defaultCharSize,0);
    mapImages.put( "rope", loadImage( "rope.png" ) );             mapImages.get("rope").resize(defaultCharSize,0);
    mapImages.put( "rat", loadImage( "rat.png" ) );               mapImages.get("rat").resize(defaultCharSize,0);
    mapImages.put( "mattock", loadImage( "mattock.png" ) );       mapImages.get("mattock").resize(defaultCharSize,0);
    mapImages.put( "antidote", loadImage( "potionGreen.png" ) );  mapImages.get("antidote").resize(defaultCharSize,0);
    mapImages.put( "healthpotion", loadImage( "potionRed.png" ) );mapImages.get("healthpotion").resize(defaultCharSize,0);
    mapImages.put( "weapon1",  loadImage( "club.png" ) );         mapImages.get("weapon1").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon2",  loadImage( "knife.png" ) );        mapImages.get("weapon2").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon3",  loadImage( "axe.png" ) );          mapImages.get("weapon3").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon4",  loadImage( "swordThin.png" ) );    mapImages.get("weapon4").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon5",  loadImage( "OldClub.png" ) );      mapImages.get("weapon5").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon6",  loadImage( "swordBroad.png" ) );   mapImages.get("weapon6").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon7",  loadImage( "NavyAxe.png" ) );      mapImages.get("weapon7").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon8",  loadImage( "swordBlue.png" ) );    mapImages.get("weapon8").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon9",  loadImage( "BarbSkill.png" ) );    mapImages.get("weapon9").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "weapon10", loadImage( "swordAwesome.png" ) ); mapImages.get("weapon10").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "heart",    loadImage( "heartInside.png" ) );       //mapImages.get("heart").resize(int(defaultCharSize*1.5),0);
    mapImages.put( "heart frame",loadImage( "heartFrame.png" ) ); mapImages.get("heart frame").resize(int(defaultCharSize*1.5),0);
    
    //Probably don't need these
    //itemPics.put( "rat", loadImage( "rat.png" ) );
    //itemPics.put( "rope", loadImage( "rope.png" ) );
    //itemPics.put( "antidote", loadImage( "antidote.png" ) );
    //itemPics.put( "mattock", loadImage( "mattock.png") );
    //itemPics.put( "lockpick", loadImage( "pickBrass.png") );
    //itemPics.put( "sword", loadImage( "MetalSword.png" ) );
    
    trapPics.put( "spike", loadImage( "trapPit.png" )  );
    trapPics.put( "rock",  loadImage( "trapRock.png" ) );
    trapPics.put( "darts", loadImage( "trapPoison.png" ) );
    trapPics.put( "snake", loadImage( "trapSnake.png" ) );
    trapPics.put( "spikeDone", loadImage( "trapPitDone.png.png" ) );
    trapPics.put( "rockDone",  loadImage( "trapRockDone.png.png" ) );
    trapPics.put( "dartsDone", loadImage( "trapPoisonDone.png.png" ) );
    trapPics.put( "snakeDone", loadImage( "trapSnakeDone.png.png" ) );
    trapPics.put( "sphinx", loadImage( "blockPath.png" ) );
    
    monsterPics.put( "error", errorPic );
    monsterPics.put( "rat",            loadImage( "rat.png" ) );
    monsterPics.put( "black rat",      loadImage( "DarkRat.png" ) );
    monsterPics.put( "ghost rat",      loadImage( "abyssRat.png" ) );
    monsterPics.put( "big rat",        loadImage( "bigBrownRat.png" ) );
    monsterPics.put( "big black rat",  loadImage( "bigDarkRat.png" ) );
    monsterPics.put( "skeleton",       loadImage( "Skeleton.png" ) );
    monsterPics.put( "black skeleton", loadImage( "DarkScimitarSkeleton.png" ) );
    monsterPics.put( "gold skeleton",  loadImage( "GoldRubySkeleton.png" ) );
    monsterPics.put( "bandit",         loadImage( "bandit.png" ) );
    monsterPics.put( "bandit mage",    loadImage( "banditMage.png" ) );
    monsterPics.put( "bandit boss",    loadImage( "banditBoss.png" ) );
    monsterPics.put( "red slime",      loadImage( "RedSlime.png" ) );
    monsterPics.put( "blue slime",     loadImage( "BlueSlime.png" ) );
    monsterPics.put( "orange slime",   loadImage( "OrangeSlime.png" ) );
    monsterPics.put( "purple slime",   loadImage( "PurpleSlime.png" ) );
    monsterPics.put( "yellow slime",   loadImage( "YellowSlime.png" ) );
    monsterPics.put( "werewolf",       loadImage( "BrownWerewolf.png" ) );
    monsterPics.put( "gray werewolf",  loadImage( "GreyWerewolf.png" ) );
    monsterPics.put( "white werewolf", loadImage( "WhiteWerewolf.png" ) );
    monsterPics.put( "black werewolf", loadImage( "DarkWerewolf.png" ) );
    monsterPics.put( "eye",            loadImage( "brownEyeBat.png" ) );
    monsterPics.put( "black eye",      loadImage( "greyEyeBat.png" ) );
    monsterPics.put( "frog",           loadImage( "DarkFrog.png" ) );
    monsterPics.put( "toad",           loadImage( "MudFrog.png" ) );
    monsterPics.put( "green spider",   loadImage( "GreenSpider.png" ) );
    monsterPics.put( "blue spider",    loadImage( "BlueSpider.png" ) );
    monsterPics.put( "red spider",     loadImage( "RedSpider.png" ) );
    monsterPics.put( "rock golem",     loadImage( "RockGolem.png" ) );
    monsterPics.put( "ice golem",      loadImage( "IceGolem.png" ) );
    monsterPics.put( "lava golem",     loadImage( "LavaGolem.png" ) );
    monsterPics.put( "iron armor",     loadImage( "IronKnight.png" ) );
    monsterPics.put( "bronze armor",   loadImage( "GoldKnight.png" ) );
    monsterPics.put( "reaper",         loadImage( "Necro.png" ) );
    monsterPics.put( "brain",          loadImage( "RedBrain.png" ) );
    monsterPics.put( "purple brain",   loadImage( "PurpleBrain.png" ) );
    monsterPics.put( "purple plant",   loadImage( "PurpleFlyTrap.png" ) );
    monsterPics.put( "yellow plant",   loadImage( "YellowFlyTrap.png" ) );
    monsterPics.put( "queen",          loadImage( "queenBee2.png" ) );
    monsterPics.put( "bee",            loadImage( "Wasp.png" ) );
    monsterPics.put( "gargoyle",       loadImage( "StoneGargoyle.png" ) );
    monsterPics.put( "black gargoyle", loadImage( "BlackGargoyle.png" ) );
    
    introPic = loadImage( "fatRat.png" );
    menuPic = loadImage( "whiteRat.png" );          menuPic.resize(100,0);
    stagePic = loadImage( "stage.png" );            stagePic.resize(500,0);
    bigDoor = loadImage( "bigWoodBackground.png" ); bigDoor.resize(width,0);
    keyhole = loadImage( "keyhole.png" );
    lockPick = loadImage( "lockPick.png" );         lockPick.resize(50,0);
    rope = loadImage( "rope.png" );                 rope.resize(50,0);
    
    creditPics.put( "ritchie", loadImage("RedTrollz.png") );
    creditPics.get( "ritchie" ).resize(100,0);
    creditPics.put( "carter", loadImage("FancierReaper.png") );
    creditPics.get( "carter" ).resize(100,0);
    creditPics.put( "lillian", loadImage("DarkAngler.png") );
    creditPics.get( "lillian" ).resize(100,0);
  }
  
  private void loadSounds( PApplet applet )
  {
    sfx.put( "jiggle", new SoundFile(applet, "jiggle.mp3") );
    sfx.put( "door", new SoundFile(applet, "door.wav") );
    sfx.put( "lock", new SoundFile(applet, "lock.mp3") );
    sfx.put( "chest", new SoundFile(applet, "chest.mp3") );
    sfx.put( "button", new SoundFile(applet, "button.mp3") );
    sfx.put( "glass", new SoundFile(applet, "glass.mp3") );
    sfx.put( "gate", new SoundFile(applet, "gate.wav") );
    sfx.put( "gulp", new SoundFile(applet, "gulp.mp3") );
  }
  
  public PVector charPos()
  {
    return character().position;
  }
  
  public PImage hairStyle( int i )
  {
    if( i < hairStyles.length )
      return hairStyles[i];
    else
      return hairStyles[0];
  }
  
  public PImage clothStyle( int i )
  {
    if( i < clothStyles.length )
      return clothStyles[i];
    else
      return clothStyles[0];
  }
  
  public PImage faceStyle( int i )
  {
    if( i < faceStyles.length )
      return faceStyles[i];
    else
      return faceStyles[0];
  }
  
  public PImage browns()
  {
    return browns;
  }
  
  public PImage skin()
  {
    return skin;
  }
  
  //************************************//
  //*** RESOLUTION SCALING FUNCTIONS ***//
  //************************************//
  //***       ChatGPT Assisted       ***//
  //************************************//
 
  int ritchieWidth = 1707;
  int ritchieHeight = 1067;
  int lilWidth = 1536;
  int lilHeight = 960;
  //int cartWidth = 2880;
  //int cartHeight = 1800;
  int cartWidth = 1440;
  int cartHeight = 900;
  
  float scaleX;
  float scaleY;

  void setResolution(int originalWidth, int originalHeight)
  {
    scaleX = (float)width / originalWidth;
    scaleY = (float)height / originalHeight;
  }

  void applyScale()
  {
    scale(scaleX, scaleY);
  }

  public float mX()
  {
    return mouseX / scaleX;
  }

  public float mY()
  {
    return mouseY / scaleY;
  }
  
  //Returns a value between 1 and 10 (inclusive)
  public int dangerLevel()
  {
    return 1 + (int(theCharacter.position.x + theCharacter.position.y))/20;
  }
  
  //************************************//
  //************************************//
}
