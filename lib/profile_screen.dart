import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedCategory = 0;
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  String _language = 'English';
  String _storagePlan = 'Premium';

  final List<Map<String, dynamic>> _categories = [
    {'label': 'Personal', 'icon': Icons.person_rounded},
    {'label': 'Security', 'icon': Icons.security_rounded},
    {'label': 'Storage', 'icon': Icons.storage_rounded},
    {'label': 'Support', 'icon': Icons.help_rounded},
  ];

  final List<Map<String, dynamic>> _recentActivities = [
    {
      'icon': Icons.file_upload_rounded,
      'title': 'Uploaded project.pdf',
      'subtitle': '2 hours ago',
      'color': Color(0xFF6366F1),
    },
    {
      'icon': Icons.folder_shared_rounded,
      'title': 'Shared photos folder',
      'subtitle': 'Yesterday',
      'color': Color(0xFF10B981),
    },
    {
      'icon': Icons.star_rounded,
      'title': 'Starred meeting_notes.docx',
      'subtitle': '2 days ago',
      'color': Color(0xFFF59E0B),
    },
    {
      'icon': Icons.download_rounded,
      'title': 'Downloaded presentation.pptx',
      'subtitle': '1 week ago',
      'color': Color(0xFFEF4444),
    },
  ];

  final List<Map<String, dynamic>> _storageStats = [
    {'type': 'Documents', 'used': 45, 'color': Color(0xFF6366F1)},
    {'type': 'Images', 'used': 30, 'color': Color(0xFF10B981)},
    {'type': 'Videos', 'used': 15, 'color': Color(0xFFF59E0B)},
    {'type': 'Other', 'used': 10, 'color': Color(0xFF6B7280)},
  ];

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Edit Profile',
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onBackground,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Phone',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar(
                  'Profile updated successfully!',
                  Icons.check_circle_rounded,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF6366F1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showSnackBar(String message, IconData icon) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            SizedBox(width: 12),
            Text(
              message,
              style: GoogleFonts.inter(fontWeight: FontWeight.w500),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: Color(0xFF10B981),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool showSwitch = false,
    bool switchValue = false,
    required Color iconColor,
    required bool isSmallDevice,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).dividerColor.withOpacity(0.1),
        ),
      ),
      child: ListTile(
        leading: Container(
          width: isSmallDevice ? 40 : 44,
          height: isSmallDevice ? 40 : 44,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: isSmallDevice ? 20 : 22),
        ),
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: isSmallDevice ? 15 : 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: isSmallDevice ? 13 : 14,
            color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
          ),
        ),
        trailing: showSwitch
            ? Switch(
                value: switchValue,
                onChanged: (value) {
                  setState(() {
                    if (title == 'Dark Mode') _isDarkMode = value;
                    if (title == 'Notifications') _notificationsEnabled = value;
                    if (title == 'Biometric Login') _biometricEnabled = value;
                  });
                },
                activeColor: Color(0xFF6366F1),
              )
            : Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Theme.of(
                  context,
                ).colorScheme.onBackground.withOpacity(0.3),
              ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildStorageProgressBar(
    Map<String, dynamic> stat,
    bool isSmallDevice,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                stat['type'],
                style: GoogleFonts.inter(
                  fontSize: isSmallDevice ? 13 : 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              Text(
                '${stat['used']}%',
                style: GoogleFonts.inter(
                  fontSize: isSmallDevice ? 13 : 14,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          LinearProgressIndicator(
            value: stat['used'] / 100,
            backgroundColor: Theme.of(context).dividerColor,
            valueColor: AlwaysStoppedAnimation<Color>(stat['color']),
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isSmallDevice = size.width < 360;

    // Responsive dimensions
    final horizontalPadding = isSmallDevice ? 12.0 : 16.0;

    // Theme colors
    final primaryColor = Color(0xFF6366F1);
    final secondaryColor = Color(0xFF8B5CF6);
    final backgroundColor = isDark ? Color(0xFF0F172A) : Color(0xFFF8FAFC);
    final surfaceColor = isDark ? Color(0xFF1E293B) : Colors.white;
    final textColor = isDark ? Colors.white : Color(0xFF0F172A);
    final subtextColor = isDark
        ? Colors.white.withOpacity(0.6)
        : Color(0xFF64748B);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Modern Header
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
                  isSmallDevice ? 16 : 20,
                ),
                child: Row(
                  children: [
                    Container(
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
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(Icons.arrow_back_rounded),
                        color: textColor,
                        iconSize: isSmallDevice ? 20 : 22,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Profile',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: isSmallDevice ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    Container(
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
                        onPressed: _showEditProfileDialog,
                        icon: Icon(Icons.edit_rounded),
                        color: textColor,
                        iconSize: isSmallDevice ? 20 : 22,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(horizontalPadding),
                  child: Column(
                    children: [
                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Profile Header Card
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [primaryColor, secondaryColor],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withOpacity(0.3),
                              blurRadius: 20,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(isSmallDevice ? 20 : 24),
                          child: Row(
                            children: [
                              Container(
                                width: isSmallDevice ? 70 : 80,
                                height: isSmallDevice ? 70 : 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white.withOpacity(0.2),
                                      Colors.white.withOpacity(0.1),
                                    ],
                                  ),
                                ),
                                child: Icon(
                                  Icons.person_rounded,
                                  color: Colors.white,
                                  size: isSmallDevice ? 32 : 36,
                                ),
                              ),
                              SizedBox(width: isSmallDevice ? 16 : 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Shanmugavel M',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: isSmallDevice ? 18 : 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'shanmugavel@example.com',
                                      style: GoogleFonts.inter(
                                        fontSize: isSmallDevice ? 13 : 14,
                                        color: Colors.white.withOpacity(0.8),
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Premium Member',
                                        style: GoogleFonts.inter(
                                          fontSize: isSmallDevice ? 11 : 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Categories Navigation
                      Container(
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.1)
                                : Colors.black.withOpacity(0.05),
                          ),
                        ),
                        padding: EdgeInsets.all(4),
                        child: Row(
                          children: List.generate(_categories.length, (index) {
                            final isSelected = _selectedCategory == index;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = index;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 200),
                                  decoration: BoxDecoration(
                                    gradient: isSelected
                                        ? LinearGradient(
                                            colors: [
                                              primaryColor,
                                              secondaryColor,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          )
                                        : null,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: primaryColor.withOpacity(
                                                0.3,
                                              ),
                                              blurRadius: 8,
                                              offset: Offset(0, 4),
                                            ),
                                          ]
                                        : null,
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: isSmallDevice ? 10 : 12,
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(
                                        _categories[index]['icon'],
                                        color: isSelected
                                            ? Colors.white
                                            : subtextColor,
                                        size: isSmallDevice ? 18 : 20,
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        _categories[index]['label'],
                                        style: GoogleFonts.inter(
                                          fontSize: isSmallDevice ? 11 : 12,
                                          fontWeight: FontWeight.w600,
                                          color: isSelected
                                              ? Colors.white
                                              : subtextColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Content based on selected category
                      if (_selectedCategory == 0) ...[
                        // Personal Settings
                        _buildSettingItem(
                          icon: Icons.person_rounded,
                          title: 'Personal Information',
                          subtitle: 'Update your profile details',
                          onTap: _showEditProfileDialog,
                          iconColor: primaryColor,
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.language_rounded,
                          title: 'Language',
                          subtitle: _language,
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: Theme.of(
                                    context,
                                  ).scaffoldBackgroundColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  title: Text('Select Language'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _buildLanguageOption(
                                        'English',
                                        isSmallDevice,
                                      ),
                                      _buildLanguageOption(
                                        'Spanish',
                                        isSmallDevice,
                                      ),
                                      _buildLanguageOption(
                                        'French',
                                        isSmallDevice,
                                      ),
                                      _buildLanguageOption(
                                        'German',
                                        isSmallDevice,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          iconColor: Color(0xFF10B981),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.notifications_rounded,
                          title: 'Notifications',
                          subtitle: 'Manage your notifications',
                          onTap: () {},
                          showSwitch: true,
                          switchValue: _notificationsEnabled,
                          iconColor: Color(0xFFF59E0B),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.dark_mode_rounded,
                          title: 'Dark Mode',
                          subtitle: 'Toggle dark theme',
                          onTap: () {},
                          showSwitch: true,
                          switchValue: _isDarkMode,
                          iconColor: Color(0xFF6B7280),
                          isSmallDevice: isSmallDevice,
                        ),
                      ] else if (_selectedCategory == 1) ...[
                        // Security Settings
                        _buildSettingItem(
                          icon: Icons.lock_rounded,
                          title: 'Change Password',
                          subtitle: 'Update your password',
                          onTap: () {
                            _showSnackBar(
                              'Password change initiated',
                              Icons.lock_rounded,
                            );
                          },
                          iconColor: primaryColor,
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.fingerprint_rounded,
                          title: 'Biometric Login',
                          subtitle: 'Use fingerprint or face ID',
                          onTap: () {},
                          showSwitch: true,
                          switchValue: _biometricEnabled,
                          iconColor: Color(0xFF10B981),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.security_rounded,
                          title: 'Two-Factor Authentication',
                          subtitle: 'Add extra security layer',
                          onTap: () {
                            _showSnackBar(
                              '2FA setup initiated',
                              Icons.security_rounded,
                            );
                          },
                          iconColor: Color(0xFFF59E0B),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.devices_rounded,
                          title: 'Connected Devices',
                          subtitle: 'Manage your active sessions',
                          onTap: () {
                            _showSnackBar(
                              'Device management opened',
                              Icons.devices_rounded,
                            );
                          },
                          iconColor: Color(0xFFEF4444),
                          isSmallDevice: isSmallDevice,
                        ),
                      ] else if (_selectedCategory == 2) ...[
                        // Storage Settings
                        Container(
                          decoration: BoxDecoration(
                            color: surfaceColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withOpacity(0.1)
                                  : Colors.black.withOpacity(0.05),
                            ),
                          ),
                          padding: EdgeInsets.all(isSmallDevice ? 16 : 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Storage Overview',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: isSmallDevice ? 16 : 18,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [primaryColor, secondaryColor],
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      _storagePlan,
                                      style: GoogleFonts.inter(
                                        fontSize: isSmallDevice ? 12 : 13,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '42.8 GB',
                                          style: GoogleFonts.plusJakartaSans(
                                            fontSize: isSmallDevice ? 20 : 24,
                                            fontWeight: FontWeight.bold,
                                            color: textColor,
                                          ),
                                        ),
                                        Text(
                                          'Used of 100 GB',
                                          style: GoogleFonts.inter(
                                            fontSize: isSmallDevice ? 13 : 14,
                                            color: subtextColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      SizedBox(
                                        width: isSmallDevice ? 60 : 70,
                                        height: isSmallDevice ? 60 : 70,
                                        child: CircularProgressIndicator(
                                          value: 0.428,
                                          strokeWidth: 6,
                                          backgroundColor: subtextColor
                                              .withOpacity(0.2),
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                primaryColor,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '43%',
                                        style: GoogleFonts.inter(
                                          fontSize: isSmallDevice ? 14 : 16,
                                          fontWeight: FontWeight.bold,
                                          color: textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              ..._storageStats
                                  .map(
                                    (stat) => _buildStorageProgressBar(
                                      stat,
                                      isSmallDevice,
                                    ),
                                  )
                                  .toList(),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        _buildSettingItem(
                          icon: Icons.upload_rounded,
                          title: 'Backup & Sync',
                          subtitle: 'Manage cloud backups',
                          onTap: () {
                            _showSnackBar(
                              'Backup settings opened',
                              Icons.upload_rounded,
                            );
                          },
                          iconColor: Color(0xFF10B981),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.cleaning_services_rounded,
                          title: 'Clear Cache',
                          subtitle: 'Free up storage space',
                          onTap: () {
                            _showSnackBar(
                              'Cache cleared successfully',
                              Icons.cleaning_services_rounded,
                            );
                          },
                          iconColor: Color(0xFFF59E0B),
                          isSmallDevice: isSmallDevice,
                        ),
                      ] else if (_selectedCategory == 3) ...[
                        // Support Settings
                        _buildSettingItem(
                          icon: Icons.help_rounded,
                          title: 'Help Center',
                          subtitle: 'Get help and support',
                          onTap: () {
                            _showSnackBar(
                              'Opening help center',
                              Icons.help_rounded,
                            );
                          },
                          iconColor: primaryColor,
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.feedback_rounded,
                          title: 'Send Feedback',
                          subtitle: 'Share your experience',
                          onTap: () {
                            _showSnackBar(
                              'Feedback dialog opened',
                              Icons.feedback_rounded,
                            );
                          },
                          iconColor: Color(0xFF10B981),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.bug_report_rounded,
                          title: 'Report Issue',
                          subtitle: 'Found a bug? Let us know',
                          onTap: () {
                            _showSnackBar(
                              'Issue reporting opened',
                              Icons.bug_report_rounded,
                            );
                          },
                          iconColor: Color(0xFFF59E0B),
                          isSmallDevice: isSmallDevice,
                        ),
                        _buildSettingItem(
                          icon: Icons.description_rounded,
                          title: 'Terms & Privacy',
                          subtitle: 'View our policies',
                          onTap: () {
                            _showSnackBar(
                              'Opening terms and privacy',
                              Icons.description_rounded,
                            );
                          },
                          iconColor: Color(0xFF6B7280),
                          isSmallDevice: isSmallDevice,
                        ),
                      ],

                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Recent Activity (only for personal tab)
                      if (_selectedCategory == 0) ...[
                        Row(
                          children: [
                            Text(
                              'Recent Activity',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: isSmallDevice ? 16 : 18,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            Spacer(),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                'View All',
                                style: GoogleFonts.inter(
                                  fontSize: isSmallDevice ? 13 : 14,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: isSmallDevice ? 12 : 16),
                        ..._recentActivities.map((activity) {
                          return Container(
                            margin: EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: surfaceColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isDark
                                    ? Colors.white.withOpacity(0.1)
                                    : Colors.black.withOpacity(0.05),
                              ),
                            ),
                            child: ListTile(
                              leading: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: activity['color'].withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  activity['icon'],
                                  color: activity['color'],
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                activity['title'],
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                              subtitle: Text(
                                activity['subtitle'],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: subtextColor,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ],

                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Logout Button
                      if (_selectedCategory == 0) ...[
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Color(0xFFFECACA)),
                          ),
                          child: TextButton(
                            onPressed: () {
                              _showLogoutDialog();
                            },
                            child: Text(
                              'Logout',
                              style: GoogleFonts.inter(
                                fontSize: isSmallDevice ? 15 : 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: isSmallDevice ? 20 : 24),
                      ],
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

  Widget _buildLanguageOption(String language, bool isSmallDevice) {
    return ListTile(
      leading: Icon(Icons.language_rounded, color: Color(0xFF6366F1)),
      title: Text(
        language,
        style: GoogleFonts.inter(
          fontWeight: _language == language ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      trailing: _language == language
          ? Icon(Icons.check_circle_rounded, color: Color(0xFF6366F1))
          : null,
      onTap: () {
        setState(() {
          _language = language;
        });
        Navigator.pop(context);
        _showSnackBar('Language changed to $language', Icons.language_rounded);
      },
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Logout',
            style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: GoogleFonts.inter(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar('Logged out successfully', Icons.logout_rounded);
                // Add your logout logic here
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFDC2626),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
