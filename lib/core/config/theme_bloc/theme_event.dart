import 'package:flutter/material.dart';

abstract class ThemeEvent {
  const ThemeEvent();
}

class ChangeTheme extends ThemeEvent {
  final ThemeMode themeMode;

  const ChangeTheme(this.themeMode);
}
