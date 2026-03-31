import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'home_viewmodel.dart';

class HomeView extends StatelessWidget {
  final Function(bool) onThemeChanged;
  final bool isDark;

  const HomeView({
    Key? key,
    required this.onThemeChanged,
    required this.isDark,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeViewModel>.reactive(
      viewModelBuilder: () => HomeViewModel(),
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          title: Text("Dark Theme "),
        ),
        body: Center(
          // child: SwitchListTile(
          //   title: Text("Dark Mode"),
          //   value: isDark,
          //   onChanged: (value) {
          //     model.toggleTheme(value);
          //     onThemeChanged(value);
          //   },
          // ),
          child: IconButton(
            onPressed: () {
              model.toggleTheme(!isDark);
              onThemeChanged(!isDark);
            },
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            tooltip: isDark ? "Switch to Light Mode" : "Switch to Dark Mode",
          ),
        ),
      ),
    );
  }
}