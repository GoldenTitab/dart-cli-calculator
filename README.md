# Dart CLI Calculator

> An interactive command-line calculator in Dart with a running result and in-memory history.

![Dart CLI Calculator demo](docs/demo.gif)

## Overview

Dart CLI Calculator is a genuinely usable interactive CLI calculator. It prompts for a first number (re-prompting on invalid input), then loops over operators (`+ - * / %`), `history`, and `exit`, keeping a running result and in-memory history entries in the form `"<prev> <op> <num> = <result>"`.

## Features

- Interactive prompt loop with a running result
- Operators: `+`, `-`, `*`, `/`, and `%`
- `history` command listing every calculation in the session, plus the current result
- `exit` command (and EOF, e.g. Ctrl+D) prints the final result and history
- Invalid numbers and operators are re-prompted instead of crashing
- Divide-by-zero and modulo-by-zero are guarded: an error is shown, the result is unchanged, and nothing is added to history
- Display formatting trims floating-point artefacts: `0.1 + 0.2` shows `0.3`, while whole numbers still show as `15.0`

## Tech Stack

| Area | Technology |
| --- | --- |
| Language | Dart (SDK `^3.11.3`) |
| Interface | Command line (`dart:io` stdin/stdout) |
| Dependencies | `path` (declared in `pubspec.yaml`) |
| Dev dependencies | `lints`, `test` |

## Getting Started

### Prerequisites

- Dart SDK `^3.11.3`

### Installation

```bash
git clone https://github.com/GoldenTitab/dart-cli-calculator.git
cd dart-cli-calculator
dart pub get
```

### Run

```bash
dart run bin/basic_calculator.dart
```

## Project Structure

```text
bin/
  basic_calculator.dart   # The whole application: prompts, operators, history
pubspec.yaml              # Package definition and dependencies
analysis_options.yaml     # Analyzer / lint configuration
CHANGELOG.md              # Change history
```

## Usage

Enter a first number, then repeat: choose an operator, enter the next number, and see the updated result. Type `history` at the operator prompt to review the session, or `exit` to finish.

```text
Enter first number: 10

Calculator started. Commands: use operators (+, -, *, /, %), 'history' to see all calculations, 'exit' to quit

Operator (+ - * / %), 'history', or 'exit': +
Enter next number: 5
Current Result: 15.0
Operator (+ - * / %), 'history', or 'exit': history

=== Calculation History ===
1. 10.0 + 5.0 = 15.0
Current Result: 15.0

Operator (+ - * / %), 'history', or 'exit': exit

=== Final Result: 15.0 ===

=== Calculation History ===
1. 10.0 + 5.0 = 15.0
```

Notes:

- History is in-memory only and is lost on exit.
- `%` on doubles follows Dart's divisor-sign remainder rule, which can be surprising for negatives.

## Contributing

Issues and pull requests are welcome. Please keep changes focused and describe what you changed and why.

## License

No license file is included in this repository.

## Author

**Ali D. Shah** — [GoldenTitab on GitHub](https://github.com/GoldenTitab)
