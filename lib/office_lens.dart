import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class OfficeLens extends StatefulWidget {
  const OfficeLens({super.key});

  @override
  State<OfficeLens> createState() => _OfficeLensState();
}

class _OfficeLensState extends State<OfficeLens>
    with SingleTickerProviderStateMixin {
  File? _selectedImage;
  String _extractedText = '';
  bool _isProcessing = false;
  bool _isEnhancing = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final List<Map<String, dynamic>> _scanModes = [
    {
      'icon': Icons.document_scanner_rounded,
      'label': 'Document',
      'color': Color(0xFF6366F1),
    },
    {
      'icon': Icons.receipt_long_rounded,
      'label': 'Receipt',
      'color': Color(0xFF10B981),
    },
    {
      'icon': Icons.business_rounded,
      'label': 'Business Card',
      'color': Color(0xFFF59E0B),
    },
    {
      'icon': Icons.note_alt_rounded,
      'label': 'Whiteboard',
      'color': Color(0xFFEF4444),
    },
  ];

  final List<Map<String, dynamic>> _recentScans = [
    {
      'name': 'Meeting Notes.pdf',
      'date': 'Today, 10:30 AM',
      'size': '2.4 MB',
      'type': 'document',
    },
    {
      'name': 'Expense Receipt.jpg',
      'date': 'Yesterday',
      'size': '1.8 MB',
      'type': 'receipt',
    },
    {
      'name': 'Business Card.png',
      'date': '2 days ago',
      'size': '3.1 MB',
      'type': 'business_card',
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _isProcessing = true;
      });

      // Simulate processing delay
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isProcessing = false;
        _extractedText =
            '''
Meeting Notes - Project Kickoff
Date: ${DateTime.now().toString().split(' ')[0]}
Attendees: John, Sarah, Mike, Lisa

Agenda:
1. Project overview and goals
2. Timeline discussion
3. Resource allocation
4. Next steps

Action Items:
- John: Prepare requirements document
- Sarah: Create project timeline
- Mike: Set up development environment
- Lisa: Design user interface mockups

Next Meeting: Next Monday, 10:00 AM
        ''';
      });
    }
  }

  void _enhanceImage() {
    if (_selectedImage != null) {
      setState(() {
        _isEnhancing = true;
      });

      // Simulate enhancement process
      Future.delayed(const Duration(seconds: 3), () {
        setState(() {
          _isEnhancing = false;
        });
        _showSnackBar(
          'Image enhanced successfully!',
          Icons.auto_awesome_rounded,
        );
      });
    }
  }

  void _extractText() {
    if (_selectedImage != null) {
      setState(() {
        _isProcessing = true;
      });

      // Simulate text extraction
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _isProcessing = false;
        });
        _showSnackBar(
          'Text extracted successfully!',
          Icons.text_fields_rounded,
        );
      });
    }
  }

  void _saveDocument() {
    if (_selectedImage != null || _extractedText.isNotEmpty) {
      _showSnackBar('Document saved to cloud!', Icons.cloud_done_rounded);
    }
  }

  void _shareDocument() {
    if (_selectedImage != null || _extractedText.isNotEmpty) {
      _showSnackBar('Sharing document...', Icons.share_rounded);
    }
  }

  void _showSnackBar(String message, IconData icon) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(
              message,
              style: GoogleFonts.inter(fontWeight: FontWeight.w500),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: const Color(0xFF10B981),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildScanModeCard(Map<String, dynamic> mode, bool isSmallDevice) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              mode['color'].withOpacity(0.1),
              mode['color'].withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: mode['color'].withOpacity(0.2)),
        ),
        child: Padding(
          padding: EdgeInsets.all(isSmallDevice ? 16 : 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: isSmallDevice ? 48 : 56,
                height: isSmallDevice ? 48 : 56,
                decoration: BoxDecoration(
                  color: mode['color'].withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  mode['icon'],
                  color: mode['color'],
                  size: isSmallDevice ? 24 : 28,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                mode['label'],
                style: GoogleFonts.inter(
                  fontSize: isSmallDevice ? 14 : 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required List<Color> gradient,
    required bool isSmallDevice,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isSmallDevice ? 12 : 16,
          vertical: isSmallDevice ? 10 : 12,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: isSmallDevice ? 18 : 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: isSmallDevice ? 14 : 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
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
    final primaryColor = const Color(0xFF6366F1);
    final secondaryColor = const Color(0xFF8B5CF6);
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
                        icon: const Icon(Icons.arrow_back_rounded),
                        color: textColor,
                        iconSize: isSmallDevice ? 20 : 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Office Lens',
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
                        onPressed: () {},
                        icon: const Icon(Icons.history_rounded),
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
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(horizontalPadding),
                  child: Column(
                    children: [
                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Scanner Preview
                      Container(
                        height: isSmallDevice ? 200 : 240,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            colors: [
                              primaryColor.withOpacity(0.1),
                              secondaryColor.withOpacity(0.1),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: primaryColor.withOpacity(0.3),
                          ),
                        ),
                        child: _selectedImage == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.document_scanner_rounded,
                                    size: isSmallDevice ? 48 : 56,
                                    color: primaryColor.withOpacity(0.5),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Ready to Scan',
                                    style: GoogleFonts.inter(
                                      fontSize: isSmallDevice ? 16 : 18,
                                      fontWeight: FontWeight.w600,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Capture documents, receipts, and more',
                                    style: GoogleFonts.inter(
                                      fontSize: isSmallDevice ? 13 : 14,
                                      color: subtextColor,
                                    ),
                                  ),
                                ],
                              )
                            : Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.file(
                                      _selectedImage!,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  if (_isEnhancing)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.5),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                    primaryColor,
                                                  ),
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              'Enhancing Image...',
                                              style: GoogleFonts.inter(
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                      ),

                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Scan Modes Grid
                      Text(
                        'Scan Modes',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: isSmallDevice ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      SizedBox(height: isSmallDevice ? 16 : 20),

                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: isSmallDevice ? 12 : 16,
                        mainAxisSpacing: isSmallDevice ? 12 : 16,
                        childAspectRatio: 1.1,
                        children: _scanModes.map((mode) {
                          return GestureDetector(
                            onTap: () => _pickImage(ImageSource.camera),
                            child: _buildScanModeCard(mode, isSmallDevice),
                          );
                        }).toList(),
                      ),

                      SizedBox(height: isSmallDevice ? 24 : 32),

                      // Action Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildActionButton(
                            icon: Icons.photo_library_rounded,
                            label: 'Gallery',
                            onTap: () => _pickImage(ImageSource.gallery),
                            gradient: [primaryColor, secondaryColor],
                            isSmallDevice: isSmallDevice,
                          ),
                          _buildActionButton(
                            icon: Icons.camera_alt_rounded,
                            label: 'Camera',
                            onTap: () => _pickImage(ImageSource.camera),
                            gradient: [Color(0xFF10B981), Color(0xFF059669)],
                            isSmallDevice: isSmallDevice,
                          ),
                        ],
                      ),

                      if (_selectedImage != null) ...[
                        SizedBox(height: isSmallDevice ? 20 : 24),

                        // Processing Actions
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
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  _buildActionButton(
                                    icon: Icons.auto_awesome_rounded,
                                    label: 'Enhance',
                                    onTap: _enhanceImage,
                                    gradient: [
                                      Color(0xFFFF6B6B),
                                      Color(0xFFFF8E53),
                                    ],
                                    isSmallDevice: isSmallDevice,
                                  ),
                                  _buildActionButton(
                                    icon: Icons.text_fields_rounded,
                                    label: 'Extract Text',
                                    onTap: _extractText,
                                    gradient: [
                                      Color(0xFF4F46E5),
                                      Color(0xFF7C3AED),
                                    ],
                                    isSmallDevice: isSmallDevice,
                                  ),
                                ],
                              ),
                              SizedBox(height: isSmallDevice ? 12 : 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  _buildActionButton(
                                    icon: Icons.cloud_done_rounded,
                                    label: 'Save',
                                    onTap: _saveDocument,
                                    gradient: [
                                      Color(0xFF059669),
                                      Color(0xFF047857),
                                    ],
                                    isSmallDevice: isSmallDevice,
                                  ),
                                  _buildActionButton(
                                    icon: Icons.share_rounded,
                                    label: 'Share',
                                    onTap: _shareDocument,
                                    gradient: [
                                      Color(0xFF6366F1),
                                      Color(0xFF8B5CF6),
                                    ],
                                    isSmallDevice: isSmallDevice,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],

                      if (_extractedText.isNotEmpty) ...[
                        SizedBox(height: isSmallDevice ? 20 : 24),

                        // Extracted Text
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
                                children: [
                                  Icon(
                                    Icons.text_fields_rounded,
                                    color: primaryColor,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Extracted Text',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: isSmallDevice ? 16 : 18,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              Text(
                                _extractedText,
                                style: GoogleFonts.inter(
                                  fontSize: isSmallDevice ? 14 : 15,
                                  color: textColor,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      SizedBox(height: isSmallDevice ? 20 : 24),

                      // Recent Scans
                      if (_recentScans.isNotEmpty) ...[
                        Row(
                          children: [
                            Text(
                              'Recent Scans',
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
                        ..._recentScans.map((scan) {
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
                                  color: primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.picture_as_pdf_rounded,
                                  color: primaryColor,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                scan['name'],
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                              subtitle: Text(
                                '${scan['date']} • ${scan['size']}',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: subtextColor,
                                ),
                              ),
                              trailing: Icon(
                                Icons.more_vert_rounded,
                                color: subtextColor,
                                size: 20,
                              ),
                            ),
                          );
                        }).toList(),
                      ],

                      SizedBox(height: isSmallDevice ? 20 : 24),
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
}
