import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../providers/translator_provider.dart';

class TranslatorHubEnhanced extends StatefulHookConsumerWidget {
  const TranslatorHubEnhanced({super.key});

  @override
  TranslatorHubEnhancedState createState() => TranslatorHubEnhancedState();
}

class TranslatorHubEnhancedState extends ConsumerState<TranslatorHubEnhanced>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0;
  String _sourceLanguage = 'English';
  String _targetLanguage = 'Hindi';
  final TextEditingController _inputController = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  Timer? _debounce;
  final SpeechToText _speech = SpeechToText();
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, String>> _languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'hi', 'name': 'Hindi'},
    {'code': 'ta', 'name': 'Tamil'},
    {'code': 'te', 'name': 'Telugu'},
    {'code': 'kn', 'name': 'Kannada'},
    {'code': 'ml', 'name': 'Malayalam'},
    {'code': 'bn', 'name': 'Bengali'},
    {'code': 'gu', 'name': 'Gujarati'},
    {'code': 'mr', 'name': 'Marathi'},
    {'code': 'pa', 'name': 'Punjabi'},
    {'code': 'ur', 'name': 'Urdu'},
    {'code': 'as', 'name': 'Assamese'},
    {'code': 'or', 'name': 'Odia (Oriya)'},
    {'code': 'sa', 'name': 'Sanskrit'},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _inputController.addListener(_onTextChanged);
    _initializeTts();
  }

  void _initializeTts() async {
    await _tts.setVolume(1.0);
    await _tts.setSpeechRate(0.5);
    await _tts.setPitch(1.0);
  }

  void _onTextChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final text = _inputController.text;
      if (text.isNotEmpty) {
        _translateText();
      } else {
        ref.read(translatorNotifierProvider.notifier).state = TranslatorState(
          translatedText: '',
          isLoading: false,
          error: null,
        );
      }
    });
  }

  void _translateText() {
    final sourceLangCode = _languages.firstWhere(
      (lang) => lang['name'] == _sourceLanguage,
    )['code']!;
    final targetLangCode = _languages.firstWhere(
      (lang) => lang['name'] == _targetLanguage,
    )['code']!;
    ref
        .read(translatorNotifierProvider.notifier)
        .translate(_inputController.text, sourceLangCode, targetLangCode);
  }

  void _startListening() async {
    bool available = await _speech.initialize(
      onError: (error) =>
          _showSnackBar('Speech recognition error', Icons.error),
    );
    if (available) {
      _speech.listen(
        onResult: (result) {
          setState(() {
            _inputController.text = result.recognizedWords;
          });
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 5),
        cancelOnError: true,
      );
      _showSnackBar('Listening...', Icons.mic_rounded);
    } else {
      _showSnackBar('Speech recognition not available', Icons.error);
    }
  }

  void _speak(String text, String languageCode) async {
    try {
      await _tts.setLanguage(languageCode);
      await _tts.speak(text);
      _showSnackBar('Playing audio...', Icons.volume_up_rounded);
    } catch (e) {
      _showSnackBar('Text-to-speech error', Icons.error);
    }
  }

  // New method for lens-like functionality (placeholder)
  void _startLensInput() {
    // Simulate camera-based text input (placeholder)
    _showSnackBar('Lens input not implemented', Icons.camera_alt_rounded);
    // For actual implementation, use google_ml_kit or similar package
    // Example: Launch camera, extract text using OCR, and set to _inputController
    setState(() {
      _inputController.text = 'Sample text from lens'; // Simulated input
    });
    _translateText();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _inputController.dispose();
    _animationController.dispose();
    _speech.stop();
    _tts.stop();
    super.dispose();
  }

  void _swapLanguages() {
    setState(() {
      final temp = _sourceLanguage;
      _sourceLanguage = _targetLanguage;
      _targetLanguage = temp;

      if (_inputController.text.isNotEmpty) {
        final tempText = _inputController.text;
        final translatorState = ref.read(translatorNotifierProvider);
        _inputController.text = translatorState.translatedText;
        ref.read(translatorNotifierProvider.notifier).state = TranslatorState(
          translatedText: tempText,
          isLoading: false,
          error: null,
        );
      }
    });
    if (_inputController.text.isNotEmpty) {
      _translateText();
    }
  }

  void _copyText() {
    final translatorState = ref.read(translatorNotifierProvider);
    if (translatorState.translatedText.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: translatorState.translatedText));
      _showSnackBar('Copied!', Icons.check_circle_rounded);
    }
  }

  void _shareText() {
    final translatorState = ref.read(translatorNotifierProvider);
    if (translatorState.translatedText.isNotEmpty) {
      _showSnackBar('Sharing...', Icons.share_rounded);
      // Placeholder for share functionality (requires share_plus package)
    }
  }

  void _saveText() {
    final translatorState = ref.read(translatorNotifierProvider);
    if (translatorState.translatedText.isNotEmpty) {
      _showSnackBar('Saved!', Icons.bookmark_rounded);
      // Placeholder for save functionality (requires shared_preferences or sqflite)
    }
  }

  void _showSnackBar(String message, IconData icon) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              message,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: const Color(0xFF8B5CF6),
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(12),
      ),
    );
  }

  Widget _buildLanguageSelector(
    String selectedLanguage,
    bool isSource,
    Color textColor,
    Color primaryColor,
    Color surfaceColor,
    bool isDark,
    double screenWidth,
  ) {
    return InkWell(
      onTap: () => _showLanguagePicker(
        isSource,
        textColor,
        primaryColor,
        surfaceColor,
        isDark,
      ),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth < 360 ? 10 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.06),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                selectedLanguage,
                style: GoogleFonts.inter(
                  fontSize: screenWidth < 360 ? 13 : 14,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 2),
            Icon(
              Icons.arrow_drop_down_rounded,
              color: textColor.withOpacity(0.6),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(
    bool isSource,
    Color textColor,
    Color primaryColor,
    Color surfaceColor,
    bool isDark,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.65,
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: textColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Text(
                  'Select Language',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _languages.length,
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  itemBuilder: (context, index) {
                    final language = _languages[index];
                    final isSelected =
                        (isSource ? _sourceLanguage : _targetLanguage) ==
                        language['name'];

                    return InkWell(
                      onTap: () {
                        setState(() {
                          if (isSource) {
                            _sourceLanguage = language['name']!;
                          } else {
                            _targetLanguage = language['name']!;
                          }
                        });
                        Navigator.pop(context);
                        if (_inputController.text.isNotEmpty) {
                          _translateText();
                        }
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? primaryColor.withOpacity(0.08)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected
                                ? primaryColor.withOpacity(0.3)
                                : isDark
                                ? Colors.white.withOpacity(0.06)
                                : Colors.black.withOpacity(0.04),
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              language['name']!,
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: isSelected ? primaryColor : textColor,
                              ),
                            ),
                            const Spacer(),
                            if (isSelected)
                              Icon(
                                Icons.check_circle,
                                color: primaryColor,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // New method for building the bottom navigation bar
  Widget _buildBottomNavigationBar({
    required Color primaryColor,
    required Color surfaceColor,
    required Color textColor,
    required bool isDark,
    required double screenWidth,
  }) {
    return Container(
      height: 80, // Large height for Gboard-like style
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(
          top: BorderSide(
            color: isDark
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.06),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavBarButton(
            icon: Icons.swap_horiz_rounded,
            label: 'Swap',
            onTap: _swapLanguages,
            primaryColor: primaryColor,
            screenWidth: screenWidth,
          ),
          _buildNavBarButton(
            icon: Icons.mic_rounded,
            label: 'Mic',
            onTap: _startListening,
            primaryColor: primaryColor,
            screenWidth: screenWidth,
          ),
          _buildNavBarButton(
            icon: Icons.camera_alt_rounded,
            label: 'Lens',
            onTap: _startLensInput,
            primaryColor: primaryColor,
            screenWidth: screenWidth,
          ),
        ],
      ),
    );
  }

  // Helper method for navigation bar buttons
  Widget _buildNavBarButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color primaryColor,
    required double screenWidth,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: primaryColor, size: screenWidth < 360 ? 24 : 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: screenWidth < 360 ? 12 : 13,
                fontWeight: FontWeight.w600,
                color: primaryColor,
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
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final translatorState = ref.watch(translatorNotifierProvider);

    // Theme colors
    final primaryColor = const Color(0xFF8B5CF6);
    final backgroundColor = isDark
        ? const Color(0xFF0F172A)
        : const Color(0xFFF8FAFC);
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final cardColor = isDark
        ? const Color(0xFF334155)
        : const Color(0xFFF1F5F9);
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subtextColor = isDark
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF64748B);

    // Trigger animation when translation updates
    if (translatorState.translatedText.isNotEmpty) {
      _animationController.forward(from: 0);
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Compact Header
            Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              decoration: BoxDecoration(
                color: surfaceColor,
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.black.withOpacity(0.06),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: textColor,
                      iconSize: 20,
                      padding: const EdgeInsets.all(8),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Translator Hub',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      onPressed: () {
                        _showSnackBar(
                          'History not implemented',
                          Icons.history_rounded,
                        );
                      },
                      icon: const Icon(Icons.history_rounded),
                      color: textColor,
                      iconSize: 20,
                      padding: const EdgeInsets.all(8),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ],
              ),
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    // Language Selection Compact
                    Container(
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.08)
                              : Colors.black.withOpacity(0.06),
                        ),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildLanguageSelector(
                              _sourceLanguage,
                              true,
                              textColor,
                              primaryColor,
                              surfaceColor,
                              isDark,
                              screenWidth,
                            ),
                          ),
                          // Removed swap button from here
                          Expanded(
                            child: _buildLanguageSelector(
                              _targetLanguage,
                              false,
                              textColor,
                              primaryColor,
                              surfaceColor,
                              isDark,
                              screenWidth,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Input Card
                    Container(
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.08)
                              : Colors.black.withOpacity(0.06),
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _sourceLanguage,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: textColor,
                                  ),
                                ),
                                if (_inputController.text.isNotEmpty)
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          final langCode = _languages
                                              .firstWhere(
                                                (lang) =>
                                                    lang['name'] ==
                                                    _sourceLanguage,
                                              )['code']!;
                                          _speak(
                                            _inputController.text,
                                            langCode,
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          child: Icon(
                                            Icons.volume_up_rounded,
                                            color: primaryColor,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          _inputController.clear();
                                          ref
                                              .read(
                                                translatorNotifierProvider
                                                    .notifier,
                                              )
                                              .state = TranslatorState(
                                            translatedText: '',
                                            isLoading: false,
                                            error: null,
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          child: Icon(
                                            Icons.close_rounded,
                                            color: subtextColor,
                                            size: 18,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                            child: TextField(
                              controller: _inputController,
                              maxLines: screenHeight < 700 ? 3 : 4,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Enter text to translate...',
                                hintStyle: GoogleFonts.inter(
                                  color: subtextColor,
                                  fontSize: 14,
                                ),
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              style: GoogleFonts.inter(
                                color: textColor,
                                fontSize: 15,
                                height: 1.4,
                              ),
                            ),
                          ),
                          // Removed mic button from here
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Translation Status
                    if (translatorState.isLoading)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  primaryColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Translating...',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (translatorState.isLoading) const SizedBox(height: 12),

                    // Error Message
                    if (translatorState.error != null)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          translatorState.error!,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                          ),
                        ),
                      ),

                    if (translatorState.error != null)
                      const SizedBox(height: 12),

                    // Output Card
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: Container(
                        constraints: BoxConstraints(
                          minHeight: screenHeight < 700 ? 100 : 120,
                        ),
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: translatorState.translatedText.isNotEmpty
                                ? primaryColor.withOpacity(0.2)
                                : isDark
                                ? Colors.white.withOpacity(0.08)
                                : Colors.black.withOpacity(0.06),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _targetLanguage,
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      final langCode = _languages.firstWhere(
                                        (lang) =>
                                            lang['name'] == _targetLanguage,
                                      )['code']!;
                                      _speak(
                                        translatorState.translatedText,
                                        langCode,
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(8),
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      child: Icon(
                                        Icons.volume_up_rounded,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(14),
                              child: translatorState.translatedText.isEmpty
                                  ? Text(
                                      'Translation will appear here...',
                                      style: GoogleFonts.inter(
                                        color: subtextColor,
                                        fontSize: 14,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    )
                                  : Text(
                                      translatorState.translatedText,
                                      style: GoogleFonts.inter(
                                        color: textColor,
                                        fontSize: 15,
                                        height: 1.4,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Action Buttons
                    if (translatorState.translatedText.isNotEmpty)
                      Row(
                        children: [
                          Expanded(
                            child: _buildActionButton(
                              icon: Icons.content_copy_rounded,
                              label: 'Copy',
                              onTap: _copyText,
                              color: primaryColor,
                              screenWidth: screenWidth,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildActionButton(
                              icon: Icons.share_rounded,
                              label: 'Share',
                              onTap: _shareText,
                              color: primaryColor,
                              screenWidth: screenWidth,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildActionButton(
                              icon: Icons.bookmark_rounded,
                              label: 'Save',
                              onTap: _saveText,
                              color: primaryColor,
                              screenWidth: screenWidth,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            // Add Bottom Navigation Bar
            _buildBottomNavigationBar(
              primaryColor: primaryColor,
              surfaceColor: surfaceColor,
              textColor: textColor,
              isDark: isDark,
              screenWidth: screenWidth,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
    required double screenWidth,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: screenWidth < 360 ? 10 : 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.25),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: screenWidth < 360 ? 12 : 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
