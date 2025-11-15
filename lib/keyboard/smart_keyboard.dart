import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'keyboard_layouts.dart';
import 'emoji_picker.dart';
import 'theme_manager.dart';
import 'settings_panel.dart';
import '../widgets/custom_keys.dart';
import '../widgets/prediction_bar.dart';
import '../widgets/text_actions.dart';

class SmartKeyboard extends StatefulWidget {
  const SmartKeyboard({super.key});

  @override
  State<SmartKeyboard> createState() => _SmartKeyboardState();
}

class _SmartKeyboardState extends State<SmartKeyboard>
    with TickerProviderStateMixin {
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isUpperCase = false;
  bool _isSymbols = false;
  bool _isSecondarySymbols = false;
  bool _isVoiceTyping = false;
  bool _showEmojiPicker = false;
  String _currentLanguage = 'English';
  int _selectedTheme = 0;
  int _selectedEmojiCategory = 0;
  late AnimationController _voiceAnimationController;
  late AnimationController _predictionController;

  List<String> _predictions = [
    'Hello',
    'Thank you',
    'How are you',
    'Good morning',
  ];

  final KeyboardLayouts _keyboardLayouts = KeyboardLayouts();
  final ThemeManager _themeManager = ThemeManager();
  final EmojiPickerData _emojiPickerData = EmojiPickerData();

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
    _voiceAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _predictionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _textController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    _voiceAnimationController.dispose();
    _predictionController.dispose();
    super.dispose();
  }

  void _insertText(String text) {
    final currentText = _textController.text;
    final selection = _textController.selection;
    final newText = currentText.replaceRange(
      selection.start,
      selection.end,
      text,
    );
    _textController.value = _textController.value.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: selection.start + text.length),
    );
    HapticFeedback.lightImpact();
  }

  void _backspace() {
    final currentText = _textController.text;
    final selection = _textController.selection;
    if (selection.start > 0) {
      final newText = currentText.replaceRange(
        selection.start - 1,
        selection.start,
        '',
      );
      _textController.value = _textController.value.copyWith(
        text: newText,
        selection: TextSelection.collapsed(offset: selection.start - 1),
      );
      HapticFeedback.lightImpact();
    }
  }

  void _insertNewLine() {
    _insertText('\n');
    HapticFeedback.lightImpact();
  }

  void _toggleCase() {
    setState(() => _isUpperCase = !_isUpperCase);
    HapticFeedback.mediumImpact();
  }

  void _toggleSymbols() {
    setState(() {
      _isSymbols = !_isSymbols;
      _isSecondarySymbols = false;
    });
    HapticFeedback.mediumImpact();
  }

  void _toggleSecondarySymbols() {
    setState(() => _isSecondarySymbols = !_isSecondarySymbols);
    HapticFeedback.mediumImpact();
  }

  void _toggleLanguage() {
    setState(() {
      final currentIndex = _keyboardLayouts.languages.indexOf(_currentLanguage);
      final nextIndex = (currentIndex + 1) % _keyboardLayouts.languages.length;
      _currentLanguage = _keyboardLayouts.languages[nextIndex];
    });
    HapticFeedback.mediumImpact();
  }

  void _toggleEmojiPicker() {
    setState(() {
      _showEmojiPicker = !_showEmojiPicker;
      if (_showEmojiPicker) {
        _isSymbols = false;
        _isSecondarySymbols = false;
      }
    });
    HapticFeedback.mediumImpact();
  }

  void _voiceTyping() {
    setState(() => _isVoiceTyping = true);
    HapticFeedback.heavyImpact();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isVoiceTyping = false;
          _insertText('Hello, this is voice typing. ');
        });
      }
    });
  }

  void _selectPrediction(String prediction) {
    _insertText('$prediction ');
    _predictionController.forward(from: 0);
    setState(() => _predictions = ['you', 'the', 'and', 'for']);
  }

  void _copyText() {
    if (_textController.text.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: _textController.text));
      _showSnackBar(
        'Copied to clipboard',
        Icons.check_circle_rounded,
        _themeManager.getCurrentTheme(_selectedTheme)['primary'],
      );
    }
  }

  void _pasteText() async {
    final data = await Clipboard.getData('text/plain');
    if (data?.text != null) {
      _insertText(data!.text!);
      _showSnackBar(
        'Text pasted',
        Icons.content_paste_rounded,
        _themeManager.getCurrentTheme(_selectedTheme)['primary'],
      );
    }
  }

  void _clearText() {
    _textController.clear();
    HapticFeedback.mediumImpact();
  }

  Map<String, dynamic> _getCurrentTheme() {
    return _themeManager.getCurrentTheme(_selectedTheme);
  }

  void _showSnackBar(String message, IconData icon, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(
              message,
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Widget _buildToolbarIconButton(
    IconData icon,
    String tooltip,
    VoidCallback onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentTheme = _getCurrentTheme();
    return Tooltip(
      message: tooltip,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 36,
            height: 36,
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
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Center(
              child: Icon(
                icon,
                size: 18,
                color: isDark ? Colors.white : currentTheme['primary'],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showThemeSelector(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.5,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: _getCurrentTheme()['gradient'],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.palette_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Choose Your Theme',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: _themeManager.themes.length,
                  itemBuilder: (context, index) {
                    final theme = _themeManager.themes[index];
                    final isSelected = index == _selectedTheme;
                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedTheme = index);
                        Navigator.pop(context);
                        HapticFeedback.mediumImpact();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: theme['gradient'],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? Colors.white
                                : Colors.transparent,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: theme['primary'].withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              bottom: 12,
                              left: 12,
                              child: Text(
                                theme['name'],
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            if (isSelected)
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check_rounded,
                                    size: 16,
                                    color: theme['primary'],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    SettingsPanel.show(
      context,
      _currentLanguage,
      _selectedTheme,
      _themeManager,
      (language, themeIndex) {
        setState(() {
          _currentLanguage = language;
          _selectedTheme = themeIndex;
        });
      },
    );
  }

  Widget _buildTextAction(IconData icon, VoidCallback onTap, String label) {
    final currentTheme = _getCurrentTheme();
    return Tooltip(
      message: label,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: currentTheme['primary'].withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: IconButton(
          icon: Icon(icon, size: 16, color: currentTheme['primary']),
          onPressed: onTap,
          padding: const EdgeInsets.all(6),
          constraints: const BoxConstraints(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isSmallDevice = size.width < 360;
    final currentTheme = _getCurrentTheme();
    final horizontalPadding = 12.0;
    final headerFontSize = isSmallDevice ? 16.0 : 18.0;
    final titleFontSize = isSmallDevice ? 22.0 : 28.0;
    final backgroundColor = isDark
        ? const Color(0xFF0F172A)
        : const Color(0xFFF8FAFC);
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final subtextColor = isDark
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF64748B);

    final currentLayout = _keyboardLayouts.getCurrentLayout(
      _currentLanguage,
      _isSymbols,
      _isSecondarySymbols,
      _isUpperCase,
      _backspace,
      _toggleCase,
    );

    final widthMultiplier = _keyboardLayouts.getWidthMultiplier(
      _currentLanguage,
      _isSymbols,
    );

    // SAME HEIGHT FOR BOTH KEYBOARD & EMOJI PICKER
    final double keyboardHeight = size.height * 0.35;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: surfaceColor,
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.black.withOpacity(0.05),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: currentTheme['gradient'],
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: currentTheme['primary'].withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: () => Navigator.pop(context),
                      padding: const EdgeInsets.all(8),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Smart Keyboard',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: headerFontSize,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          _currentLanguage,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: currentTheme['primary'],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: currentTheme['primary'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.palette_rounded,
                        color: currentTheme['primary'],
                        size: 20,
                      ),
                      onPressed: () => _showThemeSelector(context),
                      padding: const EdgeInsets.all(8),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    decoration: BoxDecoration(
                      color: currentTheme['primary'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.settings_rounded,
                        color: currentTheme['primary'],
                        size: 20,
                      ),
                      onPressed: () => _showSettings(context),
                      padding: const EdgeInsets.all(8),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ],
              ),
            ),

            // Text Input Area
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: currentTheme['gradient'],
                        ).createShader(bounds),
                        child: Text(
                          'Type Something\nAmazing',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.2,
                            letterSpacing: -1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Smart predictions • Voice input • Multi-language • Emoji',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: subtextColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              currentTheme['primary'].withOpacity(0.03),
                              currentTheme['secondary'].withOpacity(0.03),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: currentTheme['primary'].withOpacity(0.2),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: currentTheme['primary'].withOpacity(0.1),
                              blurRadius: 15,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            TextField(
                              controller: _textController,
                              focusNode: _focusNode,
                              maxLines: null,
                              minLines: 4,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Start typing something amazing...',
                                hintStyle: GoogleFonts.inter(
                                  color: subtextColor.withOpacity(0.5),
                                  fontSize: 15,
                                ),
                                contentPadding: const EdgeInsets.all(16),
                              ),
                              style: TextStyle(
                                fontFamily: _currentLanguage == 'Tamil'
                                    ? 'NotoSansTamil'
                                    : GoogleFonts.inter().fontFamily,
                                color: textColor,
                                fontSize: 16,
                                height: 1.5,
                              ),
                            ),
                            if (_textController.text.isNotEmpty)
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      color: currentTheme['primary']
                                          .withOpacity(0.1),
                                      width: 1,
                                    ),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 4,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    _buildTextAction(
                                      Icons.content_copy_rounded,
                                      _copyText,
                                      'Copy',
                                    ),
                                    _buildTextAction(
                                      Icons.content_paste_rounded,
                                      _pasteText,
                                      'Paste',
                                    ),
                                    _buildTextAction(
                                      Icons.clear_rounded,
                                      _clearText,
                                      'Clear',
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_predictions.isNotEmpty)
                        PredictionBar(
                          predictions: _predictions,
                          onPredictionSelected: _selectPrediction,
                          currentTheme: currentTheme,
                          textColor: textColor,
                        ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),

            // Toolbar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: surfaceColor,
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.black.withOpacity(0.05),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildToolbarIconButton(
                    Icons.settings_rounded,
                    'Settings',
                    () => _showSettings(context),
                  ),
                  _buildToolbarIconButton(
                    Icons.content_paste_rounded,
                    'Clipboard',
                    _pasteText,
                  ),
                  _buildToolbarIconButton(
                    Icons.emoji_emotions_rounded,
                    'Emoji',
                    _toggleEmojiPicker,
                  ),
                  _buildToolbarIconButton(
                    Icons.mic_rounded,
                    'Voice Typing',
                    _voiceTyping,
                  ),
                  _buildToolbarIconButton(
                    Icons.language_rounded,
                    'Change Language',
                    _toggleLanguage,
                  ),
                ],
              ),
            ),

            // ──────────────────────────────────────────────────────
            // KEYBOARD / EMOJI PICKER — SAME SIZE
            // ──────────────────────────────────────────────────────
            if (_showEmojiPicker)
              Container(
                height: keyboardHeight,
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  border: Border(
                    top: BorderSide(
                      color: currentTheme['primary'].withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: currentTheme['primary'].withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -8),
                    ),
                  ],
                ),
                child: EmojiPicker(
                  emojiCategories: _emojiPickerData.emojiCategories,
                  selectedCategory: _selectedEmojiCategory,
                  onCategoryChanged: (i) =>
                      setState(() => _selectedEmojiCategory = i),
                  onEmojiSelected: _insertText,
                  onBackspace: _backspace,
                  onSpace: () => _insertText(' '),
                  onToggleEmojiPicker: _toggleEmojiPicker,
                  onToggleSymbols: () =>
                      setState(() => _isSecondarySymbols = true),
                  currentTheme: currentTheme,
                ),
              )
            else
              Container(
                height: keyboardHeight,
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  border: Border(
                    top: BorderSide(
                      color: currentTheme['primary'].withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: currentTheme['primary'].withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Column(
                  children: [
                    // Key Rows
                    Expanded(
                      child: Column(
                        children: [
                          if (_currentLanguage != 'Tamil')
                            _keyboardLayouts.buildKeyboardRow(
                              context,
                              _keyboardLayouts.numberRow.map((e) => e).toList(),
                              _insertText,
                              _currentLanguage,
                              _isUpperCase,
                              widthMultiplier: 1.0,
                            ),
                          Expanded(
                            child: Column(
                              children: currentLayout.map((row) {
                                return Expanded(
                                  child: _keyboardLayouts.buildKeyboardRow(
                                    context,
                                    row,
                                    _insertText,
                                    _currentLanguage,
                                    _isUpperCase,
                                    widthMultiplier: widthMultiplier,
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Bottom Action Row
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: _isSymbols
                            ? [
                                CustomKeys.buildTextActionKey(
                                  context,
                                  'ABC',
                                  _toggleSymbols,
                                  width: 1.5,
                                  isSpecial: true,
                                  currentTheme: currentTheme,
                                ),
                                CustomKeys.buildTextActionKey(
                                  context,
                                  _isSecondarySymbols ? '123' : '#+=',
                                  () => setState(
                                    () => _isSecondarySymbols =
                                        !_isSecondarySymbols,
                                  ),
                                  width: 1.5,
                                  isSpecial: true,
                                  currentTheme: currentTheme,
                                ),
                                Expanded(
                                  child: CustomKeys.buildActionKey(
                                    context,
                                    Icons.space_bar_rounded,
                                    () => _insertText(' '),
                                    width: 3.0,
                                    currentTheme: currentTheme,
                                  ),
                                ),
                                CustomKeys.buildActionKey(
                                  context,
                                  Icons.keyboard_return_rounded,
                                  _insertNewLine,
                                  width: 1.5,
                                  currentTheme: currentTheme,
                                ),
                                CustomKeys.buildActionKey(
                                  context,
                                  Icons.search_rounded,
                                  () => _showSnackBar(
                                    'Search',
                                    Icons.search_rounded,
                                    currentTheme['primary'],
                                  ),
                                  width: 1.5,
                                  isSpecial: true,
                                  currentTheme: currentTheme,
                                ),
                              ]
                            : [
                                CustomKeys.buildTextActionKey(
                                  context,
                                  _isSymbols ? 'ABC' : '123',
                                  _toggleSymbols,
                                  width: 1.5,
                                  isSpecial: true,
                                  currentTheme: currentTheme,
                                ),
                                if (!_isSymbols)
                                  CustomKeys.buildActionKey(
                                    context,
                                    Icons.language_rounded,
                                    _toggleLanguage,
                                    width: 1.5,
                                    isSpecial: true,
                                    currentTheme: currentTheme,
                                  ),
                                Expanded(
                                  child: CustomKeys.buildActionKey(
                                    context,
                                    Icons.space_bar_rounded,
                                    () => _insertText(' '),
                                    width: _isSymbols ? 4.0 : 3.5,
                                    currentTheme: currentTheme,
                                  ),
                                ),
                                CustomKeys.buildTextActionKey(
                                  context,
                                  '.',
                                  () => _insertText('.'),
                                  width: 1.5,
                                  isSpecial: false,
                                  currentTheme: currentTheme,
                                ),
                                CustomKeys.buildActionKey(
                                  context,
                                  Icons.search_rounded,
                                  () => _showSnackBar(
                                    'Search',
                                    Icons.search_rounded,
                                    currentTheme['primary'],
                                  ),
                                  width: 1.5,
                                  isSpecial: true,
                                  currentTheme: currentTheme,
                                ),
                              ],
                      ),
                    ),

                    // Voice Typing Bar
                    if (_isVoiceTyping)
                      AnimatedBuilder(
                        animation: _voiceAnimationController,
                        builder: (context, child) {
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            margin: const EdgeInsets.only(bottom: 6),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: currentTheme['gradient'],
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.mic_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Listening...',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                ...List.generate(
                                  3,
                                  (i) => Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 1,
                                    ),
                                    width: 2,
                                    height:
                                        2 +
                                        (_voiceAnimationController.value *
                                            8 *
                                            ((i + 1) / 3)),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
