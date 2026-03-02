/// Application spacing constants
/// Provides consistent spacing throughout the app
class AppSpacing {

  AppSpacing._();
  AppSpacing();
  // Base spacing unit (4px)
  static const double unit = 4.0;

  // Predefined spacing values
  static const double xs = unit; // 4px
  static const double sm = unit * 2; // 8px
  static const double md = unit * 4; // 16px
  static const double lg = unit * 6; // 24px
  static const double xl = unit * 8; // 32px
  static const double xxl = unit * 12; // 48px
  static const double xxxl = unit * 16; // 64px

  // Edge insets
  static const double screenPadding = md;
  static const double cardPadding = md;
  static const double listItemPadding = md;
}
