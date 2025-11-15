import 'package:flutter/material.dart';
import '../widgets/custom_keys.dart';

class KeyboardLayouts {
  final List<String> languages = [
    'English',
    'Tamil',
    'Spanish',
    'French',
    'German',
    'Italian',
  ];

  final List<String> numberRow = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '0',
  ];

  final Map<String, List<String>> tamilVariants = {
    'க': [
      'க்',
      'க',
      'கா',
      'கி',
      'கீ',
      'கு',
      'கூ',
      'கெ',
      'கே',
      'கை',
      'கொ',
      'கோ',
      'கௌ',
    ],
    'ங': [
      'ங்',
      'ங',
      'ஙா',
      'ஙி',
      'ஙீ',
      'ஙு',
      'ஙூ',
      'ஙெ',
      'ஙே',
      'ஙை',
      'ஙொ',
      'ஙோ',
      'ஙௌ',
    ],
    'ச': [
      'ச்',
      'ச',
      'சா',
      'சி',
      'சீ',
      'சு',
      'சூ',
      'செ',
      'சே',
      'சை',
      'சொ',
      'சோ',
      'சௌ',
    ],
    'ஞ': [
      'ஞ்',
      'ஞ',
      'ஞா',
      'ஞி',
      'ஞீ',
      'ஞு',
      'ஞூ',
      'ஞெ',
      'ஞே',
      'ஞை',
      'ஞொ',
      'ஞோ',
      'ஞௌ',
    ],
    'ட': [
      'ட்',
      'ட',
      'டா',
      'டி',
      'டீ',
      'டு',
      'டூ',
      'டெ',
      'டே',
      'டை',
      'டொ',
      'டோ',
      'டௌ',
    ],
    'ண': [
      'ண்',
      'ண',
      'ணா',
      'ணி',
      'ணீ',
      'ணு',
      'ணூ',
      'ணெ',
      'ணே',
      'ணை',
      'ணொ',
      'ணோ',
      'ணௌ',
    ],
    'த': [
      'த்',
      'த',
      'தா',
      'தி',
      'தீ',
      'து',
      'தூ',
      'தெ',
      'தே',
      'தை',
      'தொ',
      'தோ',
      'தௌ',
    ],
    'ந': [
      'ந்',
      'ந',
      'நா',
      'நி',
      'நீ',
      'நு',
      'நூ',
      'நெ',
      'நே',
      'நை',
      'நொ',
      'நோ',
      'நௌ',
    ],
    'ப': [
      'ப்',
      'ப',
      'பா',
      'பி',
      'பீ',
      'பு',
      'பூ',
      'பெ',
      'பே',
      'பை',
      'பொ',
      'போ',
      'பௌ',
    ],
    'ம': [
      'ம்',
      'ம',
      'மா',
      'மி',
      'மீ',
      'மு',
      'மூ',
      'மெ',
      'மே',
      'மை',
      'மொ',
      'மோ',
      'மௌ',
    ],
    'ய': [
      'ய்',
      'ய',
      'யா',
      'யி',
      'யீ',
      'யு',
      'யூ',
      'யெ',
      'யே',
      'யை',
      'யொ',
      'யோ',
      'யௌ',
    ],
    'ர': [
      'ர்',
      'ர',
      'ரா',
      'ரி',
      'ரீ',
      'ரு',
      'ரூ',
      'ரெ',
      'ரே',
      'ரை',
      'ரொ',
      'ரோ',
      'ரௌ',
    ],
    'ல': [
      'ல்',
      'ல',
      'லா',
      'லி',
      'லீ',
      'லு',
      'லூ',
      'லெ',
      'லே',
      'லை',
      'லொ',
      'லோ',
      'லௌ',
    ],
    'வ': [
      'வ்',
      'வ',
      'வா',
      'வி',
      'வீ',
      'வு',
      'வூ',
      'வெ',
      'வே',
      'வை',
      'வொ',
      'வோ',
      'வௌ',
    ],
    'ழ': [
      'ழ்',
      'ழ',
      'ழா',
      'ழி',
      'ழீ',
      'ழு',
      'ழூ',
      'ழெ',
      'ழே',
      'ழை',
      'ழொ',
      'ழோ',
      'ழௌ',
    ],
    'ள': [
      'ள்',
      'ள',
      'ளா',
      'ளி',
      'ளீ',
      'ளu',
      'ளூ',
      'ளெ',
      'ளே',
      'ளை',
      'ளொ',
      'ளோ',
      'ளௌ',
    ],
    'ற': [
      'ற்',
      'ற',
      'றா',
      'றி',
      'றீ',
      'று',
      'றூ',
      'றெ',
      'றே',
      'றை',
      'றொ',
      'றோ',
      'றௌ',
    ],
    'ன': [
      'ன்',
      'ன',
      'னா',
      'னி',
      'னீ',
      'னu',
      'னூ',
      'னெ',
      'னே',
      'னை',
      'னொ',
      'னோ',
      'னௌ',
    ],
  };
  final List<String> tamilVowels = [
    'அ',
    'ஆ',
    'இ',
    'ஈ',
    'உ',
    'ஊ',
    'எ',
    'ஏ',
    'ஐ',
    'ஒ',
    'ஓ',
    'ஔ',
  ];

  final ValueNotifier<String> selectedConsonant = ValueNotifier<String>('');

  // -----------------------------------------------------------------
  // ----------------------- PUBLIC BUILD ----------------------------
  // -----------------------------------------------------------------
  Widget buildKeyboard(
    BuildContext context,
    String currentLanguage,
    Function(String) onKeyPressed,
  ) {
    return ValueListenableBuilder<String>(
      valueListenable: selectedConsonant,
      builder: (context, consonant, _) {
        final rows = getCurrentLayout(
          currentLanguage,
          false,
          false,
          false,
          () {},
          () {},
        );

        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // ---------- Variant header ----------
            if (currentLanguage == 'Tamil' && consonant.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$consonant - இணை எழுத்துக்கள்',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                    ),
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () => selectedConsonant.value = '',
                      child: const Icon(
                        Icons.close,
                        size: 20,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),

            // ---------- Variant row (appears only when a consonant is chosen) ----------
            if (currentLanguage == 'Tamil' && consonant.isNotEmpty)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder:
                    (Widget child, Animation<double> animation) =>
                        ScaleTransition(scale: animation, child: child),
                child: buildKeyboardRow(
                  context,
                  tamilVariants[consonant]!,
                  onKeyPressed,
                  currentLanguage,
                  false,
                  key: ValueKey('variant_$consonant'),
                ),
              ),

            // ---------- Normal rows ----------
            ...rows.map((row) {
              // give the top normal row a different key when variants are shown
              final rowKey =
                  currentLanguage == 'Tamil' &&
                      consonant.isNotEmpty &&
                      row == rows[0]
                  ? ValueKey('normal_top_hidden')
                  : null;

              return AnimatedSwitcher(
                key: rowKey,
                duration: const Duration(milliseconds: 200),
                transitionBuilder:
                    (Widget child, Animation<double> animation) =>
                        FadeTransition(opacity: animation, child: child),
                child: buildKeyboardRow(
                  context,
                  row,
                  onKeyPressed,
                  currentLanguage,
                  false,
                ),
              );
            }).toList(),
          ],
        );
      },
    );
  }

  // -----------------------------------------------------------------
  // ----------------------- LAYOUT GETTERS -------------------------
  // -----------------------------------------------------------------
  List<List<dynamic>> getCurrentLayout(
    String currentLanguage,
    bool isSymbols,
    bool isSecondarySymbols,
    bool isUpperCase,
    VoidCallback onBackspace,
    VoidCallback onToggleCase,
  ) {
    if (currentLanguage == 'Tamil') {
      return tamilLayout(onBackspace);
    } else if (isSymbols) {
      return isSecondarySymbols
          ? secondarySymbolLayout(onBackspace)
          : primarySymbolLayout(onBackspace);
    } else {
      return alphaLayout(isUpperCase, onBackspace, onToggleCase);
    }
  }

  double getWidthMultiplier(String currentLanguage, bool isSymbols) {
    if (currentLanguage == 'Tamil') return 10.0 / 9.0;
    if (isSymbols) return 10.0 / 8.0;
    return 1.0;
  }

  // -----------------------------------------------------------------
  // ----------------------- ENGLISH / SYMBOL -----------------------
  // -----------------------------------------------------------------
  List<List<dynamic>> alphaLayout(
    bool isUpperCase,
    VoidCallback onBackspace,
    VoidCallback onToggleCase,
  ) {
    return [
      ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'],
      ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'],
      [
        CustomKeys.buildActionKeyData(
          isUpperCase
              ? Icons.keyboard_capslock_rounded
              : Icons.keyboard_arrow_up_rounded,
          onToggleCase,
          width: 1.5,
        ),
        'z',
        'x',
        'c',
        'v',
        'b',
        'n',
        'm',
        CustomKeys.buildActionKeyData(
          Icons.backspace_outlined,
          onBackspace,
          width: 1.5,
        ),
      ],
    ];
  }

  List<List<dynamic>> primarySymbolLayout(VoidCallback onBackspace) => [
    ['!', '@', '`', '\$', '%', '^', '&', '*'],
    ['(', ')', '-', '_', '=', '+', '/', '?'],
    // UPDATED: Replace first two symbols with special ### key and add Indian Rupee symbol
    [
      // Special ### key that will be handled as a special action key
      CustomKeys.buildActionKeyData(
        Icons.grid_view_rounded, // Using an icon that represents grid/more
        () {
          // This will be replaced with the actual functionality in buildKeyboardRow
        },
        width: 1.3, // Double width to replace two keys
      ),
      '₹', // Indian Rupee symbol added here
      '"',
      '\'',
      ',',
      '.',
      '<',
      '>',
    ],
  ];

  List<List<dynamic>> secondarySymbolLayout(VoidCallback onBackspace) => [
    ['~', '`', '|', '\\', '[', ']', '{', '}'],
    ['+', '=', '£', '€', '¥', '¢', '§', '°'],
    ['√', 'π', '÷', '×', 'µ', '¶', '©', '®'],
  ];

  // -----------------------------------------------------------------
  // -------------------------- TAMIL -------------------------------
  // -----------------------------------------------------------------
  List<List<dynamic>> tamilLayout(VoidCallback onBackspace) {
    // Normal top row (hidden when a variant row is shown)
    final normalTop = ['அ', 'ஆ', 'இ', 'க', 'ங', 'ச', 'ஞ', 'ட', 'ண'];

    // If a consonant is selected we **replace** the top row with the variant row
    // (the variant row itself is built outside in `buildKeyboard`).
    final topRow = selectedConsonant.value.isNotEmpty
        ? [] // empty → will be hidden by the AnimatedSwitcher above
        : normalTop;

    return [
      topRow,
      ['ஈ', 'உ', 'ஊ', 'த', 'ந', 'ப', 'ம', 'ய', 'ர'],
      ['எ', 'ஏ', 'ஐ', 'ல', 'வ', 'ழ', 'ள', 'ற', 'ன'],
      [
        'ஒ',
        'ஓ',
        'ஔ',
        'ஜ',
        'ஷ',
        'ஸ',
        'ஹ',
        'க்ஷ',
        CustomKeys.buildActionKeyData(
          Icons.backspace_outlined,
          onBackspace,
          width: 1.2,
        ),
      ],
    ];
  }

  // -----------------------------------------------------------------
  // ----------------------- ROW BUILDER ----------------------------
  // -----------------------------------------------------------------
  Widget buildKeyboardRow(
    BuildContext context,
    List<dynamic> keys,
    Function(String) onKeyPressed,
    String currentLanguage,
    bool isUpperCase, {
    Key? key,
    double widthMultiplier = 1.0,
  }) {
    return ValueListenableBuilder<String>(
      key: key,
      valueListenable: selectedConsonant,
      builder: (context, consonant, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: keys.map((key) {
                if (key is String) {
                  final displayChar = isUpperCase && currentLanguage != 'Tamil'
                      ? key.toUpperCase()
                      : key;

                  return CustomKeys.buildKey(
                    context,
                    displayChar,
                    () {
                      // ---- Consonant → show variants ----
                      if (currentLanguage == 'Tamil' &&
                          tamilVariants.containsKey(displayChar)) {
                        selectedConsonant.value = displayChar;
                        return;
                      }

                      // ---- Vowel + selected consonant → output the combined glyph ----
                      if (currentLanguage == 'Tamil' &&
                          tamilVowels.contains(displayChar) &&
                          consonant.isNotEmpty) {
                        final variants = tamilVariants[consonant]!;
                        final vowelIdx = tamilVowels.indexOf(displayChar);
                        if (vowelIdx >= 0 && vowelIdx < variants.length) {
                          onKeyPressed(variants[vowelIdx]);
                        }
                        selectedConsonant.value = '';
                        return;
                      }

                      // ---- Normal character ----
                      selectedConsonant.value = '';
                      onKeyPressed(displayChar);
                    },
                    width: widthMultiplier,
                    currentLanguage: currentLanguage,
                  );
                } else if (key is Map<String, dynamic>) {
                  // Handle special action keys
                  if (key['icon'] == Icons.grid_view_rounded) {
                    // This is our special ### key
                    return CustomKeys.buildTextActionKey(
                      context,
                      '###',
                      () {
                        // Add functionality for ### key here
                        // For now, let's insert '###' text
                        onKeyPressed('###');
                      },
                      width: key['width'],
                      isSpecial: true, // This gives it the special styling
                    );
                  } else {
                    return CustomKeys.buildActionKey(
                      context,
                      key['icon'],
                      key['onTap'],
                      width: key['width'],
                    );
                  }
                } else {
                  return const SizedBox.shrink();
                }
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
