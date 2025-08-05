import 'package:intl/intl.dart';

class NumberFormatter {
  static final NumberFormat _usFormatter = NumberFormat('#,##0.00', 'en_US');

  static String format(double value) {
    return _usFormatter.format(value);
  }

  static List<String> formatList(List<double> values) {
    return values.map((v) => format(v)).toList();
  }
}
