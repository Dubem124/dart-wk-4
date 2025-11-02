import 'dart:io';

void stringManipulation(String input) {
  // Concatenation
  String greeting = "Hello, " + input;

  // Interpolation
  String interpolated = "Welcome, $input!";

  // Substring
  String sub = input.length >= 3 ? input.substring(0, 3) : input;

  // Case conversion
  String upper = input.toUpperCase();
  String lower = input.toLowerCase();

  // Reverse
  String reversed = input.split('').reversed.join();

  // Length
  int length = input.length;

  print("Concatenation: $greeting");
  print("Interpolation: $interpolated");
  print("Substring: $sub");
  print("Uppercase: $upper");
  print("Lowercase: $lower");
  print("Reversed: $reversed");
  print("Length: $length");
}

void collectionsDemo() {
  // List
  List<String> fruits = ['Apple', 'Banana'];
  fruits.add('Mango');
  fruits.remove('Banana');
  print("List:");
  for (var fruit in fruits) {
    print(fruit);
  }

  // Set
  Set<int> numbers = {1, 2, 3};
  numbers.add(2); // won't be added again
  numbers.remove(1);
  print("Set:");
  for (var number in numbers) {
    print(number);
  }

  // Map
  Map<String, int> scores = {'Alice': 90, 'Bob': 85};
  scores['Charlie'] = 88;
  scores.remove('Bob');
  print("Map:");
  scores.forEach((key, value) => print("$key: $value"));
}

void fileHandlingDemo() async {
  try {
    // Read from file
    final inputFile = File('input.txt');
    String content = await inputFile.readAsString();
    print("File content: $content");

    // Write to file
    final outputFile = File('output.txt');
    await outputFile.writeAsString('Processed: $content');
    print("Data written to output.txt");
  } catch (e) {
    print("Error during file operation: $e");
  }
}

void dateTimeDemo() {
  DateTime now = DateTime.now();
  DateTime future = now.add(Duration(days: 5));
  DateTime past = now.subtract(Duration(days: 3));

  Duration difference = future.difference(past);

  print("Now: $now");
  print("Future (+5 days): $future");
  print("Past (-3 days): $past");
  print("Difference between future and past: ${difference.inDays} days");
}

void main() async {
  print("Enter a string:");
  String? input = stdin.readLineSync();

  if (input != null && input.isNotEmpty) {
    // String manipulation
    String reversed = input.split('').reversed.join();
    int length = input.length;
    String timestamp = DateTime.now().toIso8601String();

    // Store in collection
    Map<String, dynamic> entry = {
      'original': input,
      'reversed': reversed,
      'length': length,
      'timestamp': timestamp,
    };

    // Save to file
    final logFile = File('log.txt');
    await logFile.writeAsString(entry.toString(), mode: FileMode.append);

    print("Entry saved with timestamp: $timestamp");
  } else {
    print("No input provided.");
  }
}
