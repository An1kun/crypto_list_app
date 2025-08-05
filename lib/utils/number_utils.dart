class NumberUtils {
  static String formatWithCommas(num number) {
    String numStr = number.toStringAsFixed(2); 
    List<String> parts = numStr.split('.');
    String intPart = parts[0];
    String decimalPart = parts[1];

    final buffer = StringBuffer();
    int count = 0;

    for (int i = intPart.length - 1; i >= 0; i--) {
      buffer.write(intPart[i]);
      count++;
      if (count == 3 && i != 0) {
        buffer.write(',');
        count = 0;
      }
    }

    String formattedInt = buffer.toString().split('').reversed.join('');
    return '$formattedInt.$decimalPart';
  }
}

extension NumberFormatting on num {
  String toCommaString() => NumberUtils.formatWithCommas(this);
}
