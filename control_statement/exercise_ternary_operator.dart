import 'dart:io';

void main() {
  stdout.write("Enter the amount you spent today: \$");
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print("No amount entered!");
    return;
  }

  double amount = double.parse(input.trim());
  String status = amount >= 500
      ? "VIP"
      : amount >= 200
          ? "Gold"
          : amount >= 100
              ? "Silver"
              : "Regular";

  print("You spent \$${amount.toStringAsFixed(2)} → Your status: $status");
}