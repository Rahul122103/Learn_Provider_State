import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int _count = 0;

  // get Value
  int getCount() => _count;

  // events
  void incrementCount() {
    _count = _count + 1;
    notifyListeners();
  }

  void decrementCount() {
    if (_count > 0) {
      _count--;
    }

    notifyListeners();
  }
}
