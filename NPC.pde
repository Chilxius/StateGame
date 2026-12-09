class NPC
{
  String question;
  String answer;
  
  NPC( String q, String a )
  {
    question = q;
    answer = a;
  }
  
  public boolean answerCorrect( String guess )
  {
    return guess.strip().toLowerCase().equals( answer.toLowerCase() );
  }
}
