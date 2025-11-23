import 'dart:io';

enum LoyaltyLevel { regular, silver, gold, vip }

void main() {
  stdout.write("Enter the amount you spent today: \$");
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print("Error: Please enter a valid amount!");
    return;
  }

  double amount = double.parse(input.trim());

  // Determine loyalty level using a clean function + switch
  LoyaltyLevel level = getLoyaltyLevel(amount);

  // Print result with nice formatting
  print("You spent \$${amount.toStringAsFixed(2)}");
  print("Your status: ${level.name.toUpperCase()} ${getEmoji(level)}");
}

// Function that returns LoyaltyLevel using switch
LoyaltyLevel getLoyaltyLevel(double amount) {
  switch (amount) {
    case >= 500:
      return LoyaltyLevel.vip;
    case >= 200:
      return LoyaltyLevel.gold;
    case >= 100:
      return LoyaltyLevel.silver;
    default:
      return LoyaltyLevel.regular;
  }
}

// Optional: Add fun emojis!
String getEmoji(LoyaltyLevel level) {
  return switch (level) {
    LoyaltyLevel.vip     => "Crown",
    LoyaltyLevel.gold    => "Medal",
    LoyaltyLevel.silver  => "Star",
    LoyaltyLevel.regular => "Heart",
  };
}