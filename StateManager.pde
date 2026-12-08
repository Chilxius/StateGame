/*
              Settings <--*  *--> Lockpick
                 ^        |  |  *--> NPC/Riddle
                 |        |  |  |
                 V        V  V  V    ,--> Win
    Splash --> Title -->  Explore --<
                 ^        ^  ^  ^    `--> Game Over
                 |        |  |  |
                 V        |  |  *--> Fight
               DressUp <--*  *--> Trap
*/

class StateManager
{
  GameData data;
  GameState state;
  GameState previousState;
  
  StateManager( PApplet applet )
  {
    data = new GameData( applet );
    
    state = new IntroScreenState( data );
    //state = new CharacterEditorState();
    //state = new TitleScreenState();
    //state = new ExploreState( data );
    //state = new MenuState();
    //state = new TrapState( data );
    //state = new TalkingState( data );
  }
  
  public void loadSounds( PApplet applet )
  {
    data.loadSounds( applet );
  }
  
  void display()
  {
    state.display(data);
  }
  
  void update()
  {
    state.update(data);
  }
  
  void keyReact( boolean pressed )
  {
    state.keyReact( this, pressed );
  }
  
  void mouseReact( boolean pressed )
  {
    state.mouseReact( this, pressed );
  }
  
  void setState( GameState newState )
  {
    previousState = state;
    state = newState;
  }
}
