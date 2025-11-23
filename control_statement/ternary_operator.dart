void main(List<String> args) {
  int batteryLevel = 50;   // Try changing this number: 15, 25, 80, etc.

  // Ternary Operator → short form of if-else
  String status = batteryLevel <= 20 ? "Low Battery" : "Battery is fine";

  print("Battery status: $status");

  // Nested ternary (a bit advanced but very common)
  String message = (status == "Battery is fine")
      ? "Able to continue"
      : "Advice to charge";

  print("The user is ${message}");
}