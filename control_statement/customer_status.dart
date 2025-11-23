import 'dart:io';

void main() {
  // Ask user for amount spent
  stdout.write("Enter the amount you spent today: \$");
  String? input = stdin.readLineSync();

  // Check if input is empty or null
  if (input == null || input.isEmpty) {
    print("No amount entered!");
    return;
  }

  // Convert String to number (double for decimal support like 199.99)
  double amount;
  try {
    amount = double.parse(input);
  } catch (e) {
    print("Invalid amount! Please enter a valid number.");
    return;
  }

  // Determine customer status
  String status;

  if (amount >= 500) {
    status = "VIP";
  } else if (amount >= 200) {
    status = "Gold";
  } else if (amount >= 100) {
    status = "Silver";
  } else {
    status = "Regular Customer";
  }

  // Print result
  print("You spent \$${amount.toStringAsFixed(2)} → Your status: $status");
}