//Big Game with State
import processing.sound.*;

StateManager manager;
DataAccessObject dao;

void setup()
{
  fullScreen();
  imageMode(CENTER);
  dao = new DataAccessObject();
  manager = new StateManager(this);
  
  println( manager.data.monsterList.size() );
  println( manager.data.monsterList.get(1).size() );
}

void draw()
{
  manager.display();
  manager.update();
  //fill(255);
  //text( ""+manager.data.theCharacter.position, 50, 50 );
  //text( ""+manager.data.dangerLevel(), 50, 150 );
}

void keyPressed()   {  manager.keyReact(true);   }
void keyReleased()  {  manager.keyReact(false);  }
void mousePressed() { manager.mouseReact(true);  }
void mouseReleased(){ manager.mouseReact(false); }
