enum EnumColor { green, yellow, red }

void main() {
  EnumColor color = EnumColor.green;   // Change to .yellow or .red to test

  switch (color) {
    case EnumColor.green:
      print("Go!");
      break;

    case EnumColor.yellow:
      print("Slow down!");
      break;

    case EnumColor.red:
      print("Stop!");
      break;
  }
}