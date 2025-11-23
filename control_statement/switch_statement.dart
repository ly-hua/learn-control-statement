void main(List<String> args) {
  final colorString = "YELLOW";  // Try: "RED", "GREEN", "YELLOW", "BLUE"

  switch (colorString) {
    case "RED":
      print("Stop!");
      break;

    case "GREEN":
      print("Go!");
      break;

    case "YELLOW":
      print("Slow Down!");
      break;

    default:
      print("Invalid color");
      break;
  }
}