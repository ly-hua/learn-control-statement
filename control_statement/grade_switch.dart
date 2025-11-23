void main() {
  int myScore = 85;  

  print("My score is $myScore and my grade is ${getGrade(myScore)}");
}

String getGrade(int score) {
  switch (score ~/ 10) {        
    case 10:                    
    case 9:                     
      return "Grade A+";
    case 8:                     
      return "Grade A";
    case 7:                     
      return "Grade B";
    case 6:                     
      return "Grade C";
    case 5:                     
      return "Grade D";
    default:
      return "You are failed";
  }
}