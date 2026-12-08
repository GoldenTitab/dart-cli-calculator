# Dart CLI Calculator

Genuinely usable interactive CLI calculator: prompt first number (re-prompt on invalid input), loop operator (`+ - * / %`, `history`, `exit`), running result, in-memory history entries `"<prev> <op> <num> = <result>"`.

## Run
```bash
dart run bin/basic_calculator.dart
```

## Example session
```
Enter first number: 10
Operator (+ - * / %), 'history', or 'exit': +
Enter next number: 5
Current Result: 15.0
Operator (+ - * / %), 'history', or 'exit': history
1. 10.0 + 5.0 = 15.0
Current Result: 15.0
Operator (+ - * / %), 'history', or 'exit': exit
=== Final Result: 15.0 ===
```

## Behaviour
- Divide/modulo by zero are guarded (error, result unchanged, nothing added to history). History is in-memory only and lost on exit.

## Bugs fixed in the 2026-11-04 audit
- Crash on EOF at the operator prompt: the operator read used `stdin.readLineSync()!` (force-unwrap), while number reads were already safe. EOF (Ctrl+D / piped input ended) is now treated exactly like `exit`, printing the final result and history.

## Notes
- `%` on doubles follows Dart's divisor-sign remainder rule, surprising for negatives.

## Fixed 2026-12-08
- `history` now always prints the current result too, so its format is the same before and after a calculation.
- Results are formatted for display (10 decimal places, trailing zeros trimmed): `0.1 + 0.2` shows `0.3`, not `0.30000000000000004`; whole numbers still show as `15.0`.
- Removed the stale "lib/ stub is dead code" note — `lib/` was already removed.
