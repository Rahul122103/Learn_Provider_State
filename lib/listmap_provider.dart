import 'package:flutter/material.dart';

class ListmapProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _mdata = [];

  // events

  void addData(Map<String, dynamic> data) {
    _mdata.add(data);
    notifyListeners();
  }

  void updateData(Map<String, dynamic> updateData, int index) {
    _mdata[index] = updateData;
    notifyListeners();
  }

  void deletData(int index) {
    _mdata.removeAt(index);
    notifyListeners();
  }

  List<Map<String, dynamic>> getData() => _mdata;
}
