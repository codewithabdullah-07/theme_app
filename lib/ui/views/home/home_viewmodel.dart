import 'package:stacked/stacked.dart';

class HomeViewModel extends BaseViewModel {
  bool isDark = false;

  void toggleTheme(bool value) {
    isDark = value;
    notifyListeners();
  }
}