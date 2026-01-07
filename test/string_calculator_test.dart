import 'package:test/test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  test('should return 0 for empty string', () {
    final calculator = StringCalculator();
    expect(calculator.add(""), 0);
  });

  test('should return number for single number string', () {
    final calculator = StringCalculator();
    expect(calculator.add("1"), 1);
  });

  test('should return sum of two numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add("1,5"), 6);
  });

  test('should return sum of multiple numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add("1,2,3,4,5"), 15);
  });

  test('should handle new lines between numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add("1\n2,3"), 6);
  });

  test('should support different delimiters', () {
    final calculator = StringCalculator();
    expect(calculator.add("//;\n1;2"), 3);
  });

  test('should throw exception for negative number', () {
    final calculator = StringCalculator();
    expect(() => calculator.add("-1"), throwsA(predicate((e) => e is Exception && e.toString() == 'Exception: negative numbers not allowed -1')));
  });

  test('should throw exception for multiple negative numbers', () {
    final calculator = StringCalculator();
    expect(() => calculator.add("-1,-2,3"), throwsA(predicate((e) => e is Exception && e.toString() == 'Exception: negative numbers not allowed -1, -2')));
  });
}
