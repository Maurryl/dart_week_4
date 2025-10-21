import 'dart:io';
import 'package:intl/intl.dart';

void main() async {
  print("Enter a string to manipulate:");
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print("No input provided.");
    return;
  }

  // String Manipulation
  String reversed = input.split('').reversed.join();
  int length = input.length;
  String upper = input.toUpperCase();
  String lower = input.toLowerCase();

  // Store results in a collection (Map)
  Map<String, dynamic> result = {
    'original': input,
    'reversed': reversed,
    'length': length,
    'upper': upper,
    'lower': lower,
    'timestamp': DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now())
  };

  // Display the results
  print("\n--- String Manipulation Results ---");
  result.forEach((key, value) => print("$key: $value"));

  // Save data to file
  var file = File('results.txt');
  try {
    await file.writeAsString(result.toString() + '\n', mode: FileMode.append);
    print("\nData saved to 'results.txt'");
  } catch (e) {
    print("Error writing to file: $e");
  }

  // Use DateTime difference example
  var now = DateTime.now();
  var yesterday = now.subtract(Duration(days: 1));
  var diff = now.difference(yesterday).inHours;
  print("\nTime difference between now and yesterday: $diff hours");
}
