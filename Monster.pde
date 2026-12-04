class Monster
{
  PImage picture;
  
  int difficulty;
  String name;
  int health;
  int power;
  
  String [] attacks = new String[3];
  String waste;
  
  Monster( String [] data, GameData gameData )
  {
    difficulty = Integer.parseInt(data[0]);
    try
    { picture = gameData.monsterPics.get( data[1] ); }
    catch( Exception e )
    { picture = gameData.errorPic; }
    name = data[2];
    health = Integer.parseInt(data[3]);
    power = Integer.parseInt(data[4]);
    for(int i = 0; i < 3; i++)
      attacks[i] = data[5+i];
    waste = data[8];
  }
  
  public int attack()
  {
    return int(random(power*0.5,power*1.5));
  }
}
