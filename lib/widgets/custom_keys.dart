// TODO Implement this library.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

class CustomKeys {
  // ✅ FIXED: Consistent key height using fixed value instead of percentage
  static const double keyHeight = 52.0; // Fixed height for all keys

  static Widget buildKey(
    BuildContext context,
    String character,
    VoidCallback onTap, {
    double width = 1.0,
    String currentLanguage = 'English',
    Map<String, dynamic>? currentTheme,
  }) {
    final size = MediaQuery.of(context).size;
    final availableWidth = size.width - 32; // Account for horizontal padding
    final baseKeyWidth = availableWidth / 10;
    final keyWidth = (baseKeyWidth * width) - 2; // Reduced margin compensation
    final isDark = Theme.of(context).brightness == Brightness.dark;

    currentTheme ??= {
      'primary': const Color(0xFF8B5CF6),
      'secondary': const Color(0xFFA78BFA),
    };

    return Container(
      width: keyWidth,
      height: keyHeight, // ✅ FIXED: Use constant height
      // ✅ FIXED: No vertical margin - spacing controlled by row padding
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
      child: GestureDetector(
        onTap: () {
          onTap();
          HapticFeedback.lightImpact();
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                isDark ? const Color(0xFF334155) : Colors.white,
                isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.08)
                  : Colors.black.withOpacity(0.06),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: currentTheme['primary'].withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Center(
            child: Text(
              character,
              style: TextStyle(
                fontFamily: currentLanguage == 'Tamil'
                    ? 'NotoSansTamil'
                    : GoogleFonts.inter().fontFamily,
                fontSize: 18, // ✅ Slightly larger for better touch targets
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildActionKey(
    BuildContext context,
    IconData icon,
    VoidCallback onTap, {
    double width = 1.0,
    bool isSpecial = false,
    Map<String, dynamic>? currentTheme,
  }) {
    final size = MediaQuery.of(context).size;
    final availableWidth = size.width - 32;
    final baseKeyWidth = availableWidth / 10;
    final keyWidth = (baseKeyWidth * width) - 2;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    currentTheme ??= {
      'primary': const Color(0xFF8B5CF6),
      'secondary': const Color(0xFFA78BFA),
      'gradient': [const Color(0xFF8B5CF6), const Color(0xFF6366F1)],
    };

    return Container(
      width: keyWidth,
      height: keyHeight, // ✅ FIXED: Use constant height
      // ✅ FIXED: Consistent horizontal margin only
      margin: const EdgeInsets.symmetric(horizontal: 1, vertical: 0),
      child: GestureDetector(
        onTap: () {
          onTap();
          HapticFeedback.lightImpact();
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: isSpecial
                ? LinearGradient(
                    colors: currentTheme['gradient'],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : LinearGradient(
                    colors: [
                      isDark
                          ? const Color(0xFF334155)
                          : const Color(0xFFF8FAFC),
                      isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFE2E8F0),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSpecial
                  ? currentTheme['primary'].withOpacity(0.3)
                  : (isDark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.black.withOpacity(0.06)),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isSpecial
                    ? currentTheme['primary'].withOpacity(0.2)
                    : (isDark
                          ? Colors.black.withOpacity(0.2)
                          : Colors.black.withOpacity(0.03)),
                blurRadius: isSpecial ? 6 : 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              icon,
              size: 20, // ✅ Consistent icon size
              color: isSpecial
                  ? Colors.white
                  : (isDark ? Colors.white : currentTheme['primary']),
            ),
          ),
        ),
      ),
    );
  }

  static Widget buildTextActionKey(
    BuildContext context,
    String label,
    VoidCallback onTap, {
    double width = 1.0,
    bool isSpecial = false,
    Map<String, dynamic>? currentTheme,
  }) {
    final size = MediaQuery.of(context).size;
    final availableWidth = size.width - 32;
    final baseKeyWidth = availableWidth / 10;
    final keyWidth = (baseKeyWidth * width) - 2;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    currentTheme ??= {
      'primary': const Color(0xFF8B5CF6),
      'secondary': const Color(0xFFA78BFA),
      'gradient': [const Color(0xFF8B5CF6), const Color(0xFF6366F1)],
    };

    return Container(
      width: keyWidth,
      height: keyHeight, // ✅ FIXED: Use constant height
      // ✅ FIXED: Consistent horizontal margin only
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
      child: GestureDetector(
        onTap: () {
          onTap();
          HapticFeedback.lightImpact();
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: isSpecial
                ? LinearGradient(
                    colors: currentTheme['gradient'],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : LinearGradient(
                    colors: [
                      isDark
                          ? const Color(0xFF334155)
                          : const Color(0xFFF8FAFC),
                      isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFE2E8F0),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSpecial
                  ? currentTheme['primary'].withOpacity(0.3)
                  : (isDark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.black.withOpacity(0.06)),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isSpecial
                    ? currentTheme['primary'].withOpacity(0.2)
                    : (isDark
                          ? Colors.black.withOpacity(0.2)
                          : Colors.black.withOpacity(0.03)),
                blurRadius: isSpecial ? 6 : 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16, // ✅ Consistent text size
                fontWeight: FontWeight.bold,
                color: isSpecial
                    ? Colors.white
                    : (isDark ? Colors.white : currentTheme['primary']),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Map<String, dynamic> buildActionKeyData(
    IconData icon,
    VoidCallback onTap, {
    double width = 1.0,
  }) {
    return {'icon': icon, 'onTap': onTap, 'width': width};
  }
}
