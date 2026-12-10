//Big Game with State
import processing.sound.*;

StateManager manager;
DataAccessObject dao;

void setup()
{
  fullScreen();
  imageMode(CENTER);
  dao = new DataAccessObject();
  manager = new StateManager(this); println(manager.data.sfx); manager.data.sfx.get("gulp").play();
}

void draw()
{
  manager.display();
  manager.update();
}

void keyPressed()   {  manager.keyReact(true);   }
void keyReleased()  {  manager.keyReact(false);  }
void mousePressed() { manager.mouseReact(true);  }
void mouseReleased(){ manager.mouseReact(false); }


boolean seeTraps = false;
boolean removeTiles = true;
