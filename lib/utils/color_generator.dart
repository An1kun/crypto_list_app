import 'dart:math';
import 'package:flutter/material.dart';

class ColorGenerator {
  static final Random _random = Random();

  static Color generateRandomColor() {
    final int red = _random.nextInt(256);
    final int green = _random.nextInt(256);
    final int blue = _random.nextInt(256);

    return Color.fromARGB(255, red, green, blue);
  }

  static List<Color> generateColorList(int count) {
    return List.generate(count, (index) => generateRandomColor());
  }
}
