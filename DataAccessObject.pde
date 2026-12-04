class DataAccessObject
{
  //Accesses the monster file and loads them into the game based on
  // their difficulty level. File data should be in this order:
  //  Monster Difficulty Level          0
  //  Monster Name                      1
  //  Monster image hashmap key         2
  //  Monster Health                    3
  //  Monster Attack Power              4
  //  Monster's 1st attack description  5
  //  Monster's 2nd attack description  6
  //  Monster's 3rd attack description  7
  //  Monster's waste turn description  8
  //  Next Monster Difficulty           0
  //  Next Monster Name                 1
  //  Next Monster Health               2
  //  etc...
  
  public HashMap<Integer,ArrayList<Monster>> getMonsterData( HashMap<String,PImage> pics )
  {
    HashMap<Integer,ArrayList<Monster>> monsterList = new HashMap<Integer,ArrayList<Monster>>();

    String [] fileData = loadStrings( "monsterData.txt" );
    String [] nextMonsterData = new String[9];
    
    for( int i = 0; i < fileData.length; i++ )
    {
      nextMonsterData[i%9] = fileData[i];
      if( i%9 == 8 )
      {
        if( !monsterList.containsKey( Integer.parseInt(nextMonsterData[0]) ) )
          monsterList.put( Integer.parseInt(nextMonsterData[0]), new ArrayList<Monster>() );
          
        monsterList.get( Integer.parseInt(nextMonsterData[0]) ).add( new Monster( nextMonsterData, pics ) );
      }
    }

    return monsterList;
  }
}
