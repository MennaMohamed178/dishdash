import 'package:flutter/material.dart';

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;   // Standard Screen Padding
  static const double xl = 24.0;
  static const double xxl = 32.0;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: lg, vertical: md);
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
}

class AppRadii {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double card = 16.0;
  static const double sheet = 24.0;
  static const double pill = 100.0;
  
  static final BorderRadius cardBorderRadius = BorderRadius.circular(card);
  static final BorderRadius pillBorderRadius = BorderRadius.circular(pill);
}
