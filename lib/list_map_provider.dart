import 'package:flutter/material.dart';

class ListMapProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _mData = [];
  void addData(Map<String, dynamic> value) {
    _mData.add(value);
    notifyListeners();
  }

  List<Map<String, dynamic>> getData() => _mData;
}
