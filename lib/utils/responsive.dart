import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension NumExtension on num {
  /// Create a SizedBox with the width set to this value.
  SizedBox get width {
    return SizedBox(width: toDouble().w);
  }

  /// Create a SizedBox with the height set to this value.
  SizedBox get hight {
    return SizedBox(height: toDouble().h);
  }
}



extension ContextExtension on BuildContext {
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  TextTheme get textTheme => Theme.of(this).textTheme;

  ThemeData get theme => Theme.of(this);
  
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  double get height => mediaQuery.size.height;

  double get width => mediaQuery.size.width;
}