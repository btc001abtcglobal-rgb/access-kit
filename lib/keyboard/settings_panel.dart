import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme_manager.dart';

class SettingsPanel {
  static void show(
    BuildContext context,
    String currentLanguage,
    int selectedTheme,
    ThemeManager themeManager,
    Function(String, int) onSettingsChanged,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentTheme = themeManager.getCurrentTheme(selectedTheme);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(
                color: isDark ? Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 12),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: currentTheme['gradient'],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.settings_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Keyboard Settings',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        _buildSettingsItem(
                          context,
                          'Language',
                          currentLanguage,
                          Icons.language_rounded,
                          () => _showLanguageSelector(
                            context,
                            setModalState,
                            currentLanguage,
                            (language) {
                              setModalState(() {
                                currentLanguage = language;
                              });
                              onSettingsChanged(language, selectedTheme);
                            },
                            themeManager,
                          ),
                          currentTheme,
                          isDark,
                        ),
                        _buildSettingsItem(
                          context,
                          'Haptic Feedback',
                          'Enabled',
                          Icons.vibration_rounded,
                          () {},
                          currentTheme,
                          isDark,
                        ),
                        _buildSettingsItem(
                          context,
                          'Sound Effects',
                          'Enabled',
                          Icons.volume_up_rounded,
                          () {},
                          currentTheme,
                          isDark,
                        ),
                        _buildSettingsItem(
                          context,
                          'Auto-correction',
                          'Enabled',
                          Icons.auto_fix_high_rounded,
                          () {},
                          currentTheme,
                          isDark,
                        ),
                        _buildSettingsItem(
                          context,
                          'Keyboard Height',
                          'Medium',
                          Icons.height_rounded,
                          () {},
                          currentTheme,
                          isDark,
                        ),
                        _buildSettingsItem(
                          context,
                          'Theme',
                          themeManager.themes[selectedTheme]['name'],
                          Icons.palette_rounded,
                          () {
                            Navigator.pop(context);
                            // Theme selector will be handled by the main widget
                          },
                          currentTheme,
                          isDark,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Widget _buildSettingsItem(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    VoidCallback onTap,
    Map<String, dynamic> currentTheme,
    bool isDark,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Color(0xFF334155) : Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.08)
                    : Colors.black.withOpacity(0.06),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: currentTheme['gradient']),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : Color(0xFF0F172A),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        value,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: isDark
                              ? Colors.white.withOpacity(0.6)
                              : Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: isDark
                      ? Colors.white.withOpacity(0.5)
                      : Color(0xFF64748B),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static void _showLanguageSelector(
    BuildContext context,
    StateSetter setModalState,
    String currentLanguage,
    Function(String) onLanguageChanged,
    ThemeManager themeManager,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentTheme = themeManager.getCurrentTheme(
      0,
    ); // Use first theme for icons

    final languages = [
      'English',
      'Tamil',
      'Spanish',
      'French',
      'German',
      'Italian',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.5,
          decoration: BoxDecoration(
            color: isDark ? Color(0xFF1E293B) : Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: currentTheme['gradient'],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.language_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Select Language',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemCount: languages.length,
                  itemBuilder: (context, index) {
                    final language = languages[index];
                    final isSelected = language == currentLanguage;
                    return Container(
                      margin: EdgeInsets.only(bottom: 8),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            onLanguageChanged(language);
                            Navigator.pop(context);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? currentTheme['primary'].withOpacity(0.1)
                                  : (isDark
                                        ? Color(0xFF334155)
                                        : Color(0xFFF8FAFC)),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? currentTheme['primary']
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.translate_rounded,
                                  color: isSelected
                                      ? currentTheme['primary']
                                      : (isDark
                                            ? Colors.white.withOpacity(0.6)
                                            : Color(0xFF64748B)),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    language,
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? currentTheme['primary']
                                          : (isDark
                                                ? Colors.white
                                                : Color(0xFF0F172A)),
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: currentTheme['primary'],
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
