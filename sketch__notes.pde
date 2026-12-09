/*

  Battle
    Fight
      Player attacks
      Check monster dead
      Monster attacks
      Check player dead
    Run
      Monster attacks
      Check player dead
      Run
    Use potion
      Full heal
*/



/*
rectMode(CENTER)
imageMode(CENTER)

push()
  //changes
pop() //changes revert

Button:
  Multiple constructors
  Needs to know:
    was I pressed?
    position
    size
    color (have a default)
    text

  Needs to be able to:
    draw self
    un-press self
    report if under mouse
    change visuals
    
Character:
  Construct on new game with defaults
  
  Needs to know:
    style and color of:
      hair
      skin
      clothes
    health
    money
    lockpicks
    rope
    
  Needs to be able to do:
    draw self
      big
      small
      
    change:
      hair
        public void setHair( int type )
        {
          hair = type;
        }
      hair color
      skin color
      face
      clothes
      clothes color
      
CREDITS INFO
Mr. Ritchie
  Exploration State
  Game Data
  Map Info
  Pause Menu
  The State Manager
  Tiles(Pieces of Map)
Carter
  Character Default and Foundation
  Credits Screen
  Title Screen
  Lockpick Game
  Battle State
Lillian
  Button
  Character Editor Screen
  Riddles
*/
