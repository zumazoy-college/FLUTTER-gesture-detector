import 'package:flutter/material.dart';
import '../models/gesture_model.dart';

class GestureViewModel with ChangeNotifier {
  GestureModel? _lastGesture;
  int _gestureCount = 0;
  final List<GestureModel> _gestureHistory = [];
  Color _backgroundColor = Colors.white;
  bool _isAnimating = false;

  // Защита от множественных срабатываний
  DateTime _lastSwipeTime = DateTime.now();
  static const Duration _swipeCooldown = Duration(milliseconds: 500);
  GestureType? _lastSwipeType;

  static const int maxHistoryLength = 5;

  GestureModel? get lastGesture => _lastGesture;
  int get gestureCount => _gestureCount;
  List<GestureModel> get gestureHistory => _gestureHistory;
  Color get backgroundColor => _backgroundColor;
  bool get isAnimating => _isAnimating;

  void handleTap() {
    _addGesture(GestureType.tap);
  }

  void handleLongPress() {
    _addGesture(GestureType.longPress);
  }

  void handleSwipe(GestureType swipeDirection) {
    final now = DateTime.now();

    // Проверяем, не был ли уже зарегистрирован такой же жест недавно
    if (now.difference(_lastSwipeTime) < _swipeCooldown &&
        _lastSwipeType == swipeDirection) {
      return; // Игнорируем повторные срабатывания того же жеста
    }

    _lastSwipeTime = now;
    _lastSwipeType = swipeDirection;

    _addGesture(swipeDirection);
    _updateBackgroundColor(swipeDirection);
  }

  void handleScale(bool isScaleIn) {
    final now = DateTime.now();

    // Для масштабирования тоже добавляем защиту
    if (now.difference(_lastSwipeTime) < _swipeCooldown) {
      return;
    }

    _lastSwipeTime = now;
    _addGesture(isScaleIn ? GestureType.scaleIn : GestureType.scaleOut);
  }

  void _addGesture(GestureType type) {
    final gesture = GestureModel(
      name: type.displayName,
      timestamp: DateTime.now(),
      type: type,
    );

    _lastGesture = gesture;
    _gestureCount++;

    _gestureHistory.insert(0, gesture);
    if (_gestureHistory.length > maxHistoryLength) {
      _gestureHistory.removeLast();
    }

    _triggerAnimation();

    notifyListeners();
  }

  void _triggerAnimation() {
    _isAnimating = true;
    notifyListeners();

    // Сбрасываем анимацию после задержки
    Future.delayed(const Duration(milliseconds: 300), () {
      _isAnimating = false;
      notifyListeners();
    });
  }

  void _updateBackgroundColor(GestureType type) {
    switch (type) {
      case GestureType.swipeLeft:
        _backgroundColor = Colors.red.shade100;
        break;
      case GestureType.swipeRight:
        _backgroundColor = Colors.blue.shade100;
        break;
      case GestureType.swipeUp:
        _backgroundColor = Colors.green.shade100;
        break;
      case GestureType.swipeDown:
        _backgroundColor = Colors.orange.shade100;
        break;
      default:
        _backgroundColor = Colors.white;
    }

    // Сбрасываем цвет фона после задержки
    if (type.toString().contains('swipe')) {
      Future.delayed(const Duration(seconds: 1), () {
        _backgroundColor = Colors.white;
        notifyListeners();
      });
    }

    notifyListeners();
  }

  void reset() {
    _lastGesture = null;
    _gestureCount = 0;
    _gestureHistory.clear();
    _backgroundColor = Colors.white;
    _isAnimating = false;
    _lastSwipeTime = DateTime.now();
    _lastSwipeType = null;
    notifyListeners();
  }
}
