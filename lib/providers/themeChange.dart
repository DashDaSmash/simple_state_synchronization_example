import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class changeThemeModel extends ChangeNotifier {
  bool _isDark = true;

  bool get isDark => _isDark;

  void changeTheme () {
    _isDark = !_isDark;
    notifyListeners();
  }
}