import 'package:flutter/material.dart';
import 'package:flutter_bloc_deep_dive/utils/extensions/theme_extension.dart';
import 'package:flutter_bloc_deep_dive/utils/theme/theme.dart';

class AppTheme {
  static ThemeData get lightTheme => MaterialTheme().light().withExtensions;

  static ThemeData get darkTheme => MaterialTheme().dark().withExtensions;
}
