void main(List<String> args) {
  int ageInputArgs;

  // Check if user provided any command-line argument
  if (args.length == 0) {
    throw Exception("Expect first args must be not null and integer");
  }

  // Convert the first argument to integer
  ageInputArgs = int.parse(args[0]);

  // Check voting eligibility
  if (ageInputArgs >= 18) {
    print("You are eligible to vote");
  } else {
    print("You are not eligible to vote yet");
  }
}