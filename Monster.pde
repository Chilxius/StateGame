class Monster
{
  PImage picture;
  
  int difficulty;
  String name;
  int health;
  int power;
  
  String [] attacks = new String[3];
  String waste;
  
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
  
  public int attack()
  {
    return int(random(power*0.5,power*1.5));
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
    text( toString(), 50, 50 );
    pop();
  }
}
