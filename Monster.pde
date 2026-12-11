class Monster
{
  PImage picture;
  
  int difficulty;
  String name;
  int health;
  int power;
  
  String [] attacks = new String[3];
  String waste;
  
  Monster( Monster m )
  {
    difficulty = m.difficulty;
    name = m.name;
    picture = m.picture;
    health = m.health;
    power = m.power;
    attacks[0] = m.attacks[0];
    attacks[1] = m.attacks[1];
    attacks[2] = m.attacks[2];
    waste = m.waste;
  }
  
  Monster( String [] data, HashMap<String,PImage> monsterPics )
  {
    difficulty = Integer.parseInt(data[0]);
    name = data[1];
    picture = monsterPics.getOrDefault(data[2], monsterPics.get("error"));
    health = Integer.parseInt(data[3]);
    power = Integer.parseInt(data[4]);
    for(int i = 0; i < 3; i++)
      attacks[i] = data[5+i];
    waste = data[8];
  }
  
  public String attack( int choice )
  {
    if( choice < 3 )
      return attacks[choice];
    else
      return waste;
  }
  
  public int attackDamage()
  {
    return max(0,int(random(power*0.5,power*1.5)))+difficulty;
  }
  
  public String toString()
  {
    return name + "\n" +
           "Level: " + difficulty + "\n" +
           "Health: " + health + "\n" +
           "Power: " + power + "\n";
  }
  
  public void showForTesting()
  {
    push();
    imageMode(CENTER);
    textAlign(LEFT);
    image( picture, width/2, height/3, 200, 200 );
    textSize(75);
    text( toString(), 50, 50 );
    textSize(50);
    for( int i = 0; i < 3; i++ )
      text( attacks[i], width*2/3, height/5*(i+1), 500, 500 );
    text( waste, width*2/3, height*4/5, 500, 500 );
    pop();
  }
}
