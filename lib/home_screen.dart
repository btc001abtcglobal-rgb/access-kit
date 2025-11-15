import 'package:access_kit/keyboard/smart_keyboard.dart';
import 'package:access_kit/office_lens.dart';
import 'package:access_kit/profile_screen.dart';
import 'package:access_kit/features/translator/ui/translator_hub.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccessKit extends StatelessWidget {
  const AccessKit({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AccessKitHome(constraints: constraints);
      },
    );
  }
}

class AccessKitHome extends StatefulWidget {
  final BoxConstraints constraints;
  const AccessKitHome({super.key, required this.constraints});

  @override
  State<AccessKitHome> createState() => _AccessKitHomeState();
}

class _AccessKitHomeState extends State<AccessKitHome> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isSmallDevice = size.width < 360;
    final isMediumDevice = size.width >= 360 && size.width < 400;

    // Responsive dimensions
    final horizontalPadding = isSmallDevice ? 12.0 : 20.0;
    final headerFontSize = isSmallDevice ? 18.0 : 22.0;
    final welcomeFontSize = isSmallDevice ? 24.0 : 30.0;
    final crossAxisCount = size.width < 340 ? 1 : 2;
    final cardAspectRatio = size.width < 340
        ? 0.95 // was 1.3 → taller on very small screens
        : (isSmallDevice
              ? 0.8 // was 0.9 → slightly taller
              : (isMediumDevice ? 0.9 : 1.0)); // was 1.0 / 1.1 → taller look
    // ↓ all reduced by 0.05

    // Theme colors with gradient
    final primaryColor = const Color(0xFF6366F1);
    final secondaryColor = const Color(0xFF8B5CF6);
    final accentColor = const Color(0xFFEC4899);
    final backgroundColor = isDark
        ? const Color(0xFF0F172A)
        : const Color(0xFFF8FAFC);
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subtextColor = isDark
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF64748B);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Modern Header with gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryColor.withOpacity(0.05),
                    secondaryColor.withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  isSmallDevice ? 16 : 20,
                  horizontalPadding,
                  isSmallDevice ? 12 : 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: isSmallDevice ? 36 : 42,
                          height: isSmallDevice ? 36 : 42,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [primaryColor, secondaryColor],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: primaryColor.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.all_inclusive_rounded,
                            color: Colors.white,
                            size: isSmallDevice ? 18 : 22,
                          ),
                        ),
                        SizedBox(width: isSmallDevice ? 10 : 12),
                        Text(
                          'Access Kit',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: headerFontSize,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: isSmallDevice ? 36 : 40,
                      height: isSmallDevice ? 36 : 40,
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.1)
                              : Colors.black.withOpacity(0.05),
                        ),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.notifications_outlined,
                          color: textColor,
                          size: isSmallDevice ? 18 : 20,
                        ),
                        onPressed: () {},
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: isSmallDevice ? 20 : 28),

                      // Welcome Section
                      Text(
                        'Hello, Shanmugavel 👋',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: welcomeFontSize,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          letterSpacing: -0.5,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: isSmallDevice ? 6 : 8),
                      Text(
                        'What would you like to do today?',
                        style: GoogleFonts.inter(
                          fontSize: isSmallDevice ? 14 : 15,
                          color: subtextColor,
                        ),
                      ),

                      SizedBox(height: isSmallDevice ? 20 : 28),

                      // Enhanced Search Bar
                      Container(
                        height: isSmallDevice ? 52 : 56,
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.1)
                                : Colors.black.withOpacity(0.05),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: isSmallDevice ? 14 : 16),
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: [primaryColor, secondaryColor],
                              ).createShader(bounds),
                              child: const Icon(
                                Icons.search_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            SizedBox(width: isSmallDevice ? 10 : 12),
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Search tools...',
                                  hintStyle: GoogleFonts.inter(
                                    color: subtextColor,
                                    fontSize: isSmallDevice ? 14 : 15,
                                  ),
                                ),
                                style: GoogleFonts.inter(
                                  color: textColor,
                                  fontSize: isSmallDevice ? 14 : 15,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(
                                right: isSmallDevice ? 6 : 8,
                              ),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [primaryColor, secondaryColor],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.mic_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: isSmallDevice ? 24 : 32),

                      // Quick Actions Label
                      Text(
                        'Quick Actions',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: isSmallDevice ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),

                      SizedBox(height: isSmallDevice ? 14 : 16),

                      // Tools Grid with modern cards
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: isSmallDevice ? 12 : 16,
                        mainAxisSpacing: isSmallDevice ? 12 : 16,
                        childAspectRatio: cardAspectRatio,
                        children: [
                          _buildModernToolCard(
                            icon: Icons.keyboard_rounded,
                            title: 'Smart Keyboard',
                            subtitle: 'Enhanced typing',
                            gradient: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SmartKeyboard(),
                              ),
                            ),
                          ),
                          _buildModernToolCard(
                            icon: Icons.translate_rounded,
                            title: 'Translator Hub',
                            subtitle: 'Instant translation',
                            gradient: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const TranslatorHubEnhanced(),
                              ),
                            ),
                          ),
                          _buildModernToolCard(
                            icon: Icons.crop_free_rounded,
                            title: 'Office Lens',
                            subtitle: 'Scan documents',
                            gradient: [Color(0xFFFFB900), Color(0xFFFFD700)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const OfficeLens(),
                              ),
                            ),
                          ),
                          _buildModernToolCard(
                            icon: Icons.wallpaper_rounded,
                            title: 'Whiteboard',
                            subtitle: 'Collaborative board',
                            gradient: [Color(0xFF00BCF2), Color(0xFF0085CA)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () {
                              // TODO: Implement Whiteboard screen
                            },
                          ),
                          _buildModernToolCard(
                            icon: Icons.task_rounded,
                            title: 'Tasks',
                            subtitle: 'Plan and manage work',
                            gradient: [Color(0xFF0078D4), Color(0xFF00BFFF)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () {
                              // Combines Microsoft To Do + Planner functionality
                            },
                          ),
                          _buildModernToolCard(
                            icon: Icons.edit_rounded,
                            title: 'OneNote',
                            subtitle: 'Quick notes',
                            gradient: [Color(0xFF7719AA), Color(0xFF9B26B6)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () {
                              // TODO: Implement OneNote or Notes screen
                            },
                          ),
                          _buildModernToolCard(
                            icon: Icons.folder_shared_rounded,
                            title: 'SharePoint',
                            subtitle: 'Team sites & docs',
                            gradient: [Color(0xFF0078D7), Color(0xFF00AEEF)],
                            isDark: isDark,
                            surfaceColor: surfaceColor,
                            textColor: textColor,
                            subtextColor: subtextColor,
                            isSmallDevice: isSmallDevice,
                            onTap: () {
                              // TODO: Implement SharePoint screen
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: isSmallDevice ? 20 : 24),
                    ],
                  ),
                ),
              ),
            ),

            // Modern Bottom Navigation
            Container(
              decoration: BoxDecoration(
                color: surfaceColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: isSmallDevice ? 12 : 16,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(
                        icon: Icons.home_rounded,
                        label: 'Home',
                        index: 0,
                        selectedIndex: _selectedIndex,
                        primaryColor: primaryColor,
                        textColor: textColor,
                        subtextColor: subtextColor,
                        isSmallDevice: isSmallDevice,
                        onTap: () => setState(() => _selectedIndex = 0),
                      ),
                      _buildNavItem(
                        icon: Icons.mic_rounded,
                        label: 'Voice',
                        index: 1,
                        selectedIndex: _selectedIndex,
                        primaryColor: primaryColor,
                        textColor: textColor,
                        subtextColor: subtextColor,
                        isSmallDevice: isSmallDevice,
                        onTap: () => setState(() => _selectedIndex = 1),
                      ),
                      _buildNavItem(
                        icon: Icons.apps_rounded,
                        label: 'Tools',
                        index: 2,
                        selectedIndex: _selectedIndex,
                        primaryColor: primaryColor,
                        textColor: textColor,
                        subtextColor: subtextColor,
                        isSmallDevice: isSmallDevice,
                        onTap: () => setState(() => _selectedIndex = 2),
                      ),
                      _buildNavItem(
                        icon: Icons.person_rounded,
                        label: 'Profile',
                        index: 3,
                        selectedIndex: _selectedIndex,
                        primaryColor: primaryColor,
                        textColor: textColor,
                        subtextColor: subtextColor,
                        isSmallDevice: isSmallDevice,
                        onTap: () => setState(() => _selectedIndex = 3),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernToolCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradient,
    required bool isDark,
    required Color surfaceColor,
    required Color textColor,
    required Color subtextColor,
    required bool isSmallDevice,
    required VoidCallback onTap, // added
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.black.withOpacity(0.05),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(isSmallDevice ? 16 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: isSmallDevice ? 48 : 56,
                height: isSmallDevice ? 48 : 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: gradient[0].withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: isSmallDevice ? 24 : 28,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: isSmallDevice ? 15 : 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: isSmallDevice ? 12 : 13,
                      color: subtextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required int selectedIndex,
    required Color primaryColor,
    required Color textColor,
    required Color subtextColor,
    required bool isSmallDevice,
    required VoidCallback onTap,
  }) {
    final isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isSmallDevice ? 12 : 16,
          vertical: isSmallDevice ? 6 : 8,
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    primaryColor.withOpacity(0.1),
                    primaryColor.withOpacity(0.05),
                  ],
                )
              : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => isSelected
                  ? LinearGradient(
                      colors: [primaryColor, primaryColor.withOpacity(0.7)],
                    ).createShader(bounds)
                  : LinearGradient(
                      colors: [subtextColor, subtextColor],
                    ).createShader(bounds),
              child: Icon(
                icon,
                color: Colors.white,
                size: isSmallDevice ? 22 : 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: isSmallDevice ? 11 : 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? primaryColor : subtextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
