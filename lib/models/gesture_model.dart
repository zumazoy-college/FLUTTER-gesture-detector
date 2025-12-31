import 'package:flutter/material.dart';

class GestureModel {
  final String name;
  final DateTime timestamp;
  final GestureType type;

  GestureModel({
    required this.name,
    required this.timestamp,
    required this.type,
  });

  @override
  String toString() {
    return name;
  }
}

enum GestureType {
  tap,
  longPress,
  swipeLeft,
  swipeRight,
  swipeUp,
  swipeDown,
  scaleIn,
  scaleOut,
}

extension GestureTypeExtension on GestureType {
  String get displayName {
    switch (this) {
      case GestureType.tap:
        return 'Обнаружено касание';
      case GestureType.longPress:
        return 'Долгое нажатие обнаружено';
      case GestureType.swipeLeft:
        return 'Свайп влево';
      case GestureType.swipeRight:
        return 'Свайп вправо';
      case GestureType.swipeUp:
        return 'Свайп вверх';
      case GestureType.swipeDown:
        return 'Свайп вниз';
      case GestureType.scaleIn:
        return 'Увеличение';
      case GestureType.scaleOut:
        return 'Уменьшение';
    }
  }

  Color get color {
    switch (this) {
      case GestureType.tap:
        return Colors.blue;
      case GestureType.longPress:
        return Colors.purple;
      case GestureType.swipeLeft:
        return Colors.red;
      case GestureType.swipeRight:
        return Colors.blue;
      case GestureType.swipeUp:
        return Colors.green;
      case GestureType.swipeDown:
        return Colors.orange;
      case GestureType.scaleIn:
        return Colors.teal;
      case GestureType.scaleOut:
        return Colors.brown;
    }
  }
}
