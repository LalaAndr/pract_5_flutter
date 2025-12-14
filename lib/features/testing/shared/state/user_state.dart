import 'package:flutter/foundation.dart';

class UserState extends ChangeNotifier {
  String _userName = "Андрусенко Лада";

  String get userName => _userName;

  void updateUserName(String newName) {
    _userName = newName;
    notifyListeners();
  }
}
