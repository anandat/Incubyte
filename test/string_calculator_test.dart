import 'package:test/test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  test('should return 0 for empty string', () {
    final calculator = StringCalculator();
    expect(calculator.add(""), 0);
  });
}
