class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    final parsedNumbers = _parseNumbers(numbers);
    _checkNegatives(parsedNumbers);
    return parsedNumbers.reduce((a, b) => a + b);
  }

  List<int> _parseNumbers(String numbers) {
    if (numbers.startsWith("//")) {
      final parts = numbers.split('\n');
      final delimiter = parts[0].substring(2);
      final numbersPart = parts.sublist(1).join('\n');
      return numbersPart.split(delimiter).map(int.parse).toList();
    }
    return numbers.split(RegExp(r'[,\n]')).map(int.parse).toList();
  }

  void _checkNegatives(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negative numbers not allowed ${negatives.join(', ')}");
    }
  }
}
