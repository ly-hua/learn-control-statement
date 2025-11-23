import 'dart:io';

void main(List<String> args) {
  int ageInputArgs;

  stdout.write("Input your age: ");
  String? ageInputString = stdin.readLineSync();

  if (ageInputString == null) {
    throw Exception("Input must be not null");
  }

  ageInputArgs = int.parse(ageInputString);

  if (ageInputArgs >= 18) {
    print("You are eligible to vote");
  } else {
    print("You are not eligible to vote yet");
  }
}