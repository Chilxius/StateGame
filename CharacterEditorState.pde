class CharacterEditorState implements GameState
{                           
  private ArrayList<Button> buttons = new ArrayList<Button>();
  private int xMid, yMid;
  
  private color[] colorPalette = { // 1. SKIN
                           #FFE7D1, #F5CFAF, #E5B288, #C98E63, #A36842, #7A4829, #4A2918,
                           #9BB58E, #5C8252, #78A8C8, #9D82C4, #CC6666, #E0C870, #7E848C,
                           // 2. HAIR
                           #F5E6C8, #DEC08A, #BA8E52, #8C5830, #5E351B, #381F11, #1C1717,
                           #EBEFF5, #8D949E, #D98A6C, #C26D65, #7FA89E, #89A3C2, #A88BB5,
                           // 3. CLOTHES
                           #D97874, #E39B6D, #E8C776, #85B58E, #7BA5C9, #A28EC4, #D98FA8,
                           #4F6D8A, #5B8A72, #B56576, #C49A6C, #6EB5B0, #A3BD75, #D97E6A};
  
  //Constructor
  CharacterEditorState(GameData data)
  {
    data.setResolution( data.lilWidth, data.lilHeight ); push(); data.applyScale();
    
    xMid = data.lilWidth/2; yMid = data.lilHeight/2;
    
    buttons.add(new Button("Back", 200, data.lilHeight - 75));
    buttons.add(new Button("Reset", 400, data.lilHeight - 75));
    CreateButtons(); //Creates all button options for color and style
    
    pop();
  }
  
  //Methods
  void update( GameData data ) {}
  
  void display( GameData data )
  {
    data.setResolution( data.lilWidth, data.lilHeight ); push(); data.applyScale();
    
    background(#292e28); noTint();
    
    rectMode(CENTER);
    
    fill(#545C52); stroke(#414740); strokeWeight(10);
    rect(xMid, 73, data.lilWidth - 10, 140); 
    rect(xMid, data.lilHeight - 78, data.lilWidth - 10, 150);
    line(xMid - 175, 150, xMid - 175, data.lilHeight - 155); 
    line(xMid + 400, 150, xMid + 400, data.lilHeight - 155);
    
    image(data.stagePic, xMid + 110, yMid + 20, 500, 580);
    
    for(int i = 0; i < buttons.size(); i++) {buttons.get(i).drawButton();} //Draws all buttons
    
    fill(255); 
    textAlign(CENTER, CENTER); //Centers text
    
    textSize(50);
    text("Color", 303, 75); text("Character", xMid + 110, 75); text("Style", 1355, 75);
    
    textSize(40);
    text("Skin", 303, 200); text("Hair", 303, 400); text("Clothes", 305, 600);
    text("Face", 1352, 200); text("Hair", 1352, 400); text("Clothes", 1352, 600);
    
    data.character().display(data, xMid + 110, yMid - 2, 400);
    
    pop();
  }
  
  void keyReact( StateManager manager, boolean pressed ) {}
  
  void mouseReact( StateManager manager, boolean pressed ) 
  {
    for(int i = 0; i < buttons.size(); i++)
    {
      //SKin hair clothes
      Button b = buttons.get(i);
      if(b.isButtonUsed(pressed, manager.data.mX(), manager.data.mY()))
      {
        if(i == 0) 
          changeState(manager, manager.previousState);
        else if(i == 1)
          manager.data.theCharacter.resetDefault();
        else if(i >= 2 && i <= 15)
          manager.data.theCharacter.setSkinColor(b.getFillColor());
        else if(i >= 16 && i <= 23)
          manager.data.theCharacter.setFaceStyle(Integer.parseInt(b.getText()));
        else if(i >= 24 && i <= 37)
          manager.data.theCharacter.setHairColor(b.getFillColor());
        else if(i >= 38 && i <= 45)
          manager.data.theCharacter.setHairStyle(Integer.parseInt(b.getText()));
        else if(i >= 46 && i <= 59)
          manager.data.theCharacter.setClothColor(b.getFillColor());
        else if(i >= 60 && i <= 67)
          manager.data.theCharacter.setClothStyle(Integer.parseInt(b.getText()));
      }
    }
  }
   
  void changeState( StateManager manager, GameState newState ) { manager.setState(newState); }
 
  //Creates the all Buttons
  private void CreateButtons()
  {
    int cIndex = 0; //cIndex means color Index
    for(int i = 250; i <= 650; i += 200)
    {
      //Both js represents the x position
      for(int j = 79; j <= 529; j += 75)
      {
        buttons.add(new Button(j, i, 40, 40, colorPalette[cIndex], color(#414740)));
        buttons.add(new Button(j, i + 75, 40, 40, colorPalette[cIndex + 7], color(#414740)));
        cIndex++;
      }
      cIndex += 7;
      
      int n = 1; //N is the number of style
      for(int j = 1240; j <= 1465; j += 75)
      {
        buttons.add(new Button("" + n, j, i, 40, 40, color(#545C52), color(#414740), color(255)));
        buttons.add(new Button("" + (n+4), j, i+75, 40, 40, color(#545C52), color(#414740), color(255)));
        n++;
      }
    }
  }
}
