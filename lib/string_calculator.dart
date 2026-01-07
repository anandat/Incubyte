class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    
    if (numbers.startsWith("//")) {
      final parts = numbers.split('\n');
      final delimiter = parts[0].substring(2);
      final numbersPart = parts.sublist(1).join('\n');
      return numbersPart.split(delimiter).map(int.parse).reduce((a, b) => a + b);
    }

    return numbers.split(RegExp(r'[,\n]')).map(int.parse).reduce((a, b) => a + b);
  }
}
