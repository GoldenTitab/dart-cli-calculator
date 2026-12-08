import 'dart:io';

double? parseNumber(String input) {
  try {
    return double.parse(input.trim());
  } catch (e) {
    return null;
  }
}

bool isValidOperator(String op) {
  return ['+', '-', '*', '/', '%'].contains(op.trim());
}

/// Format a double for display: trims float artefacts (0.1 + 0.2 shows as
/// 0.3, not 0.30000000000000004) while keeping the ".0" style for whole
/// numbers (15.0 stays 15.0).
String fmt(double value) {
  final fixed = value.toStringAsFixed(10);
  final trimmed = fixed.replaceAll(RegExp(r'0+$'), '');
  return trimmed.endsWith('.') ? '${trimmed}0' : trimmed;
}

void main() {
  List<String> history = [];
  late double result;

  while (true) {
    stdout.write("Enter first number: ");
    String? input = stdin.readLineSync();
    double? num = parseNumber(input ?? '');

    if (num != null) {
      result = num;
      break;
    } else {
      print("Invalid input! Please enter a valid number.");
    }
  }

  print(
    "\nCalculator started. Commands: use operators (+, -, *, /, %), 'history' to see all calculations, 'exit' to quit\n",
  );

  while (true) {
    stdout.write("Operator (+ - * / %), 'history', or 'exit': ");
    String? opInput = stdin.readLineSync();
    if (opInput == null) {
      print("\n=== Final Result: ${fmt(result)} ===");
      if (history.isNotEmpty) {
        print("\n=== Calculation History ===");
        for (int i = 0; i < history.length; i++) {
          print("${i + 1}. ${history[i]}");
        }
      }
      break;
    }
    String op = opInput.toLowerCase().trim();

    if (op == 'exit') {
      print("\n=== Final Result: ${fmt(result)} ===");
      if (history.isNotEmpty) {
        print("\n=== Calculation History ===");
        for (int i = 0; i < history.length; i++) {
          print("${i + 1}. ${history[i]}");
        }
      }
      break;
    }

    if (op == 'history') {
      if (history.isEmpty) {
        print("No calculations yet.");
      } else {
        print("\n=== Calculation History ===");
        for (int i = 0; i < history.length; i++) {
          print("${i + 1}. ${history[i]}");
        }
      }
      print("Current Result: ${fmt(result)}\n");
      continue;
    }

    if (!isValidOperator(op)) {
      print("Invalid operator! Use +, -, *, /, or %");
      continue;
    }

    double? num;
    while (num == null) {
      stdout.write("Enter next number: ");
      String? input = stdin.readLineSync();
      num = parseNumber(input ?? '');

      if (num == null) {
        print("Invalid input! Please enter a valid number.");
      }
    }

    double previousResult = result;
    String calculation = "${fmt(previousResult)} $op ${fmt(num)}";

    switch (op) {
      case "+":
        result = result + num;
        break;
      case "-":
        result = result - num;
        break;
      case "*":
        result = result * num;
        break;
      case "/":
        if (num == 0) {
          print("Error: Cannot divide by zero!");
          continue;
        }
        result = result / num;
        break;
      case "%":
        if (num == 0) {
          print("Error: Cannot modulo by zero!");
          continue;
        }
        result = result % num;
        break;
    }

    history.add("$calculation = ${fmt(result)}");
    print("Current Result: ${fmt(result)}");
  }
}
