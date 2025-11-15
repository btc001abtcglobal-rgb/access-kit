import 'dart:ui';

class ThemeManager {
  final List<Map<String, dynamic>> themes = [
    {
      'name': 'Violet',
      'primary': Color(0xFF8B5CF6),
      'secondary': Color(0xFFA78BFA),
      'gradient': [Color(0xFF8B5CF6), Color(0xFF6366F1)],
    },
    {
      'name': 'Ocean',
      'primary': Color(0xFF0EA5E9),
      'secondary': Color(0xFF06B6D4),
      'gradient': [Color(0xFF0EA5E9), Color(0xFF06B6D4)],
    },
    {
      'name': 'Sunset',
      'primary': Color(0xFFF59E0B),
      'secondary': Color(0xFFEF4444),
      'gradient': [Color(0xFFF59E0B), Color(0xFFEF4444)],
    },
    {
      'name': 'Forest',
      'primary': Color(0xFF10B981),
      'secondary': Color(0xFF059669),
      'gradient': [Color(0xFF10B981), Color(0xFF34D399)],
    },
    {
      'name': 'Rose',
      'primary': Color(0xFFEC4899),
      'secondary': Color(0xFFF472B6),
      'gradient': [Color(0xFFEC4899), Color(0xFFF472B6)],
    },
  ];

  Map<String, dynamic> getCurrentTheme(int selectedTheme) {
    return themes[selectedTheme];
  }
}
