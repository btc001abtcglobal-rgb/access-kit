// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter/services.dart';

// class SmartKeyboard extends StatefulWidget {
//   const SmartKeyboard({super.key});

//   @override
//   State<SmartKeyboard> createState() => _SmartKeyboardState();
// }

// class _SmartKeyboardState extends State<SmartKeyboard>
//     with TickerProviderStateMixin {
//   final TextEditingController _textController = TextEditingController();
//   final FocusNode _focusNode = FocusNode();
//   bool _isUpperCase = false;
//   bool _isSymbols = false;
//   bool _isSecondarySymbols = false;
//   bool _isVoiceTyping = false;
//   bool _showEmojiPicker = false; // New state for emoji picker
//   String _currentLanguage = 'English';
//   int _selectedTheme = 0;
//   int _selectedEmojiCategory = 0; // New state for emoji category
//   late AnimationController _voiceAnimationController;
//   late AnimationController _predictionController;

//   List<String> _predictions = [
//     'Hello',
//     'Thank you',
//     'How are you',
//     'Good morning',
//   ];

//   final List<String> _languages = [
//     'English',
//     'Tamil',
//     'Spanish',
//     'French',
//     'German',
//     'Italian',
//   ];

//   final List<Map<String, dynamic>> _themes = [
//     {
//       'name': 'Violet',
//       'primary': Color(0xFF8B5CF6),
//       'secondary': Color(0xFFA78BFA),
//       'gradient': [Color(0xFF8B5CF6), Color(0xFF6366F1)],
//     },
//     {
//       'name': 'Ocean',
//       'primary': Color(0xFF0EA5E9),
//       'secondary': Color(0xFF06B6D4),
//       'gradient': [Color(0xFF0EA5E9), Color(0xFF06B6D4)],
//     },
//     {
//       'name': 'Sunset',
//       'primary': Color(0xFFF59E0B),
//       'secondary': Color(0xFFEF4444),
//       'gradient': [Color(0xFFF59E0B), Color(0xFFEF4444)],
//     },
//     {
//       'name': 'Forest',
//       'primary': Color(0xFF10B981),
//       'secondary': Color(0xFF059669),
//       'gradient': [Color(0xFF10B981), Color(0xFF34D399)],
//     },
//     {
//       'name': 'Rose',
//       'primary': Color(0xFFEC4899),
//       'secondary': Color(0xFFF472B6),
//       'gradient': [Color(0xFFEC4899), Color(0xFFF472B6)],
//     },
//   ];

//   // Emoji categories and data
//   final List<Map<String, dynamic>> _emojiCategories = [
//     {
//       'name': 'Smileys & People',
//       'icon': Icons.emoji_emotions,
//       'emojis': [
//         '😀',
//         '😃',
//         '😄',
//         '😁',
//         '😆',
//         '😅',
//         '😂',
//         '🤣',
//         '😊',
//         '😇',
//         '🙂',
//         '🙃',
//         '😉',
//         '😌',
//         '😍',
//         '🥰',
//         '😘',
//         '😗',
//         '😙',
//         '😚',
//         '😋',
//         '😛',
//         '😜',
//         '🤪',
//         '😝',
//         '🤑',
//         '🤗',
//         '🤭',
//         '🤫',
//         '🤔',
//         '🤐',
//         '🤨',
//         '😐',
//         '😑',
//         '😶',
//         '😏',
//         '😒',
//         '🙄',
//         '😬',
//         '🤥',
//         '😌',
//         '😔',
//         '😪',
//         '🤤',
//         '😴',
//         '😷',
//         '🤒',
//         '🤕',
//         '🤢',
//         '🤮',
//         '🤧',
//         '🥵',
//         '🥶',
//         '🥴',
//         '😵',
//         '🤯',
//         '🤠',
//         '🥳',
//         '😎',
//         '🤓',
//         '🧐',
//         '😕',
//         '😟',
//         '🙁',
//         '☹️',
//         '😮',
//         '😯',
//         '😲',
//         '😳',
//         '🥺',
//         '😦',
//         '😧',
//         '😨',
//         '😰',
//         '😥',
//         '😢',
//         '😭',
//         '😱',
//         '😖',
//         '😣',
//         '😞',
//         '😓',
//         '😩',
//         '😫',
//         '🥱',
//         '😤',
//         '😡',
//         '😠',
//         '🤬',
//         '😈',
//         '👿',
//         '💀',
//         '☠️',
//         '💩',
//         '🤡',
//         '👹',
//         '👺',
//         '👻',
//         '👽',
//         '👾',
//         '🤖',
//         '😺',
//         '😸',
//         '😹',
//         '😻',
//         '😼',
//         '😽',
//         '🙀',
//         '😿',
//         '😾',
//         '👋',
//         '🤚',
//         '✋',
//         '🖖',
//         '👌',
//         '🤌',
//         '🤏',
//         '✌️',
//         '🤞',
//         '🤟',
//         '🤘',
//         '🤙',
//         '👈',
//         '👉',
//         '👆',
//         '🖕',
//         '👇',
//         '☝️',
//         '👍',
//         '👎',
//         '✊',
//         '👊',
//         '🤛',
//         '🤜',
//         '👏',
//         '🙌',
//         '🫶',
//         '👐',
//         '🤲',
//         '🤝',
//         '🙏',
//         '💅',
//         '🤳',
//         '💪',
//         '🦾',
//         '🦿',
//         '🦵',
//         '🦶',
//         '👣',
//         '👂',
//         '🦻',
//         '👃',
//         '🧠',
//         '🫀',
//         '🫁',
//         '🦷',
//         '🦴',
//         '👀',
//         '👁️',
//         '👅',
//         '👄',
//         '🫦',
//         '🦰',
//         '🦱',
//         '🦳',
//         '🦲',
//         '👶',
//         '🧒',
//         '👦',
//         '👧',
//         '🧑',
//         '👨',
//         '👩',
//         '🧓',
//         '👴',
//         '👵',
//         '🧔',
//         '🧔‍♂️',
//         '🧔‍♀️',
//         '👨‍🦰',
//         '👩‍🦰',
//         '👨‍🦱',
//         '👩‍🦱',
//         '👨‍🦳',
//         '👩‍🦳',
//         '👨‍🦲',
//         '👩‍🦲',
//         '🧑‍🦰',
//         '🧑‍🦱',
//         '🧑‍🦳',
//         '🧑‍🦲',
//         '👯',
//         '🧑‍🤝‍🧑',
//         '👨‍🤝‍👨',
//         '👩‍🤝‍👩',
//         '🧑‍❤️‍🧑',
//         '👩‍❤️‍👩',
//         '👨‍❤️‍👨',
//         '💏',
//         '💑',
//         '👪',
//         '👨‍👩‍👧',
//         '👨‍👩‍👧‍👦',
//         '👨‍👨‍👧',
//         '👩‍👩‍👦',
//         '🧑‍🍼',
//         '🧑‍⚕️',
//         '🧑‍🏫',
//         '🧑‍💻',
//         '🧑‍🎓',
//         '🧑‍🍳',
//         '🧑‍🚀',
//         '🧑‍🎤',
//         '🧑‍✈️',
//         '👮',
//         '🕵️',
//         '💂',
//         '🧙',
//         '🧚',
//         '🧛',
//         '🧜',
//         '🧝',
//         '🧞',
//         '🧟',
//         '💆',
//         '💇',
//         '🧖',
//         '🧘',
//         '💃',
//         '🕺',
//         '🕴️',
//         '🧎',
//         '🧍',
//         '👯‍♀️',
//         '🧑‍🤝‍🧑',
//         '🧑‍❤️‍💋‍🧑',
//       ],
//     },
//     {
//       'name': 'Animals & Nature',
//       'icon': Icons.pets,
//       'emojis': [
//         '🐶',
//         '🐱',
//         '🐭',
//         '🐹',
//         '🐰',
//         '🦊',
//         '🐻',
//         '🐼',
//         '🐨',
//         '🐯',
//         '🦁',
//         '🐮',
//         '🐷',
//         '🐸',
//         '🐵',
//         '🐔',
//         '🐧',
//         '🐦',
//         '🐤',
//         '🐣',
//         '🐥',
//         '🦆',
//         '🦅',
//         '🦉',
//         '🦇',
//         '🐺',
//         '🐗',
//         '🐴',
//         '🦄',
//         '🐝',
//         '🐛',
//         '🦋',
//         '🐌',
//         '🐞',
//         '🐜',
//         '🪲',
//         '🐢',
//         '🐍',
//         '🦎',
//         '🐙',
//         '🦑',
//         '🦞',
//         '🦀',
//         '🐡',
//         '🐠',
//         '🐟',
//         '🐬',
//         '🐳',
//         '🐋',
//         '🦈',
//         '🐊',
//         '🦧',
//         '🦍',
//         '🦣',
//         '🐘',
//         '🦛',
//         '🦏',
//         '🦒',
//         '🐫',
//         '🐪',
//         '🦙',
//         '🦘',
//         '🐃',
//         '🐂',
//         '🐄',
//         '🐎',
//         '🐖',
//         '🐏',
//         '🐑',
//         '🦮',
//         '🐕',
//         '🐩',
//         '🐈',
//         '🐓',
//         '🦃',
//         '🕊️',
//         '🐇',
//         '🦝',
//         '🦨',
//         '🦡',
//         '🦦',
//         '🦥',
//         '🦔',
//         '🐾',
//         '🌵',
//         '🎄',
//         '🌲',
//         '🌳',
//         '🌴',
//         '🌱',
//         '🌿',
//         '☘️',
//         '🍀',
//         '🎍',
//         '🌾',
//         '🌺',
//         '🌸',
//         '🌼',
//         '🌻',
//         '🌞',
//         '🌝',
//         '🌛',
//         '🌜',
//         '🌚',
//         '🌕',
//         '🌖',
//         '🌗',
//         '🌘',
//         '🌑',
//         '🌒',
//         '🌓',
//         '🌔',
//         '🌙',
//         '🌎',
//         '🌍',
//         '🌏',
//         '💫',
//         '⭐',
//         '🌟',
//         '✨',
//         '⚡',
//         '☄️',
//         '💥',
//         '🔥',
//         '🌈',
//         '☀️',
//         '⛅',
//         '🌤️',
//         '🌥️',
//         '🌦️',
//         '🌧️',
//         '⛈️',
//         '🌩️',
//         '🌨️',
//         '❄️',
//         '☃️',
//         '⛄',
//         '🌬️',
//         '💨',
//         '💧',
//         '💦',
//         '☔',
//         '🌊',
//         '🌫️',
//       ],
//     },
//     {
//       'name': 'Food & Drink',
//       'icon': Icons.restaurant,
//       'emojis': [
//         '🍇',
//         '🍈',
//         '🍉',
//         '🍊',
//         '🍋',
//         '🍌',
//         '🍍',
//         '🥭',
//         '🍎',
//         '🍏',
//         '🍐',
//         '🍑',
//         '🍒',
//         '🍓',
//         '🫐',
//         '🥝',
//         '🍅',
//         '🫒',
//         '🥥',
//         '🥑',
//         '🍆',
//         '🥔',
//         '🥕',
//         '🌽',
//         '🌶️',
//         '🫑',
//         '🥒',
//         '🥬',
//         '🥦',
//         '🧄',
//         '🧅',
//         '🍄',
//         '🥜',
//         '🌰',
//         '🍞',
//         '🥐',
//         '🥖',
//         '🫓',
//         '🥨',
//         '🥯',
//         '🧇',
//         '🧀',
//         '🍖',
//         '🍗',
//         '🥩',
//         '🥓',
//         '🍔',
//         '🍟',
//         '🍕',
//         '🌭',
//         '🥪',
//         '🌮',
//         '🌯',
//         '🫔',
//         '🥙',
//         '🧆',
//         '🥚',
//         '🍳',
//         '🥘',
//         '🍲',
//         '🫕',
//         '🥣',
//         '🧂',
//         '🍿',
//         '🧈',
//         '🧇',
//         '🍱',
//         '🍘',
//         '🍙',
//         '🍚',
//         '🍛',
//         '🍜',
//         '🍝',
//         '🍠',
//         '🍢',
//         '🍣',
//         '🍤',
//         '🍥',
//         '🥮',
//         '🍡',
//         '🥟',
//         '🥠',
//         '🥡',
//         '🦀',
//         '🦞',
//         '🦐',
//         '🦑',
//         '🍦',
//         '🍧',
//         '🍨',
//         '🍩',
//         '🍪',
//         '🎂',
//         '🍰',
//         '🧁',
//         '🥧',
//         '🍫',
//         '🍬',
//         '🍭',
//         '🍮',
//         '🍯',
//         '🍼',
//         '🥛',
//         '☕',
//         '🍵',
//         '🍶',
//         '🍺',
//         '🍻',
//         '🥂',
//         '🍷',
//         '🍸',
//         '🍹',
//         '🧃',
//         '🧉',
//         '🧊',
//         '🫖',
//         '🧋',
//         '🧇',
//       ],
//     },
//     {
//       'name': 'Activities',
//       'icon': Icons.sports_soccer,
//       'emojis': [
//         '⚽',
//         '🏀',
//         '🏈',
//         '⚾',
//         '🎾',
//         '🏐',
//         '🏉',
//         '🎱',
//         '🪀',
//         '🏓',
//         '🏸',
//         '🥅',
//         '🏒',
//         '🏑',
//         '🏏',
//         '⛳',
//         '🏹',
//         '🎣',
//         '🤿',
//         '🥊',
//         '🥋',
//         '🎽',
//         '🛹',
//         '🛼',
//         '🛷',
//         '⛸️',
//         '🥌',
//         '🎿',
//         '⛷️',
//         '🏂',
//         '🏋️',
//         '🤸',
//         '🤼',
//         '🤽',
//         '🤾',
//         '🧗',
//         '🧘',
//         '🏇',
//         '🏆',
//         '🏅',
//         '🎖️',
//         '🥇',
//         '🥈',
//         '🥉',
//         '🎭',
//         '🎨',
//         '🎬',
//         '🎤',
//         '🎧',
//         '🎼',
//         '🎹',
//         '🥁',
//         '🎷',
//         '🎺',
//         '🎸',
//         '🎻',
//         '🪗',
//         '🎮',
//         '🕹️',
//         '🎲',
//         '♟️',
//         '🧩',
//         '🪁',
//         '🪀',
//         '🎯',
//         '🎳',
//         '🛶',
//         '🧭',
//         '🧱',
//       ],
//     },
//     {
//       'name': 'Travel & Places',
//       'icon': Icons.flight,
//       'emojis': [
//         '🚗',
//         '🚕',
//         '🚙',
//         '🚌',
//         '🚎',
//         '🏎️',
//         '🚓',
//         '🚑',
//         '🚒',
//         '🚐',
//         '🛻',
//         '🚚',
//         '🚛',
//         '🚜',
//         '🦽',
//         '🦼',
//         '🛴',
//         '🚲',
//         '🛵',
//         '🏍️',
//         '🚄',
//         '🚅',
//         '🚈',
//         '🚉',
//         '🚂',
//         '🚆',
//         '🚇',
//         '🚊',
//         '🚋',
//         '🚝',
//         '🚞',
//         '🚁',
//         '🛩️',
//         '✈️',
//         '🛫',
//         '🛬',
//         '🪂',
//         '💺',
//         '🚀',
//         '🛸',
//         '🚢',
//         '⛴️',
//         '🚤',
//         '🛥️',
//         '⛵',
//         '🛶',
//         '⚓',
//         '🪝',
//         '🏗️',
//         '🏭',
//         '🌋',
//         '🗻',
//         '🏕️',
//         '🏖️',
//         '🏜️',
//         '🏝️',
//         '🏞️',
//         '🏟️',
//         '🏛️',
//         '🏗️',
//         '🏘️',
//         '🏙️',
//         '🏚️',
//         '🏠',
//         '🏡',
//         '🏢',
//         '🏣',
//         '🏤',
//         '🏥',
//         '🏦',
//         '🏨',
//         '🏩',
//         '🏪',
//         '🏫',
//         '🏬',
//         '🏭',
//         '🏯',
//         '🏰',
//         '⛪',
//         '🕌',
//         '🛕',
//         '🕍',
//         '⛩️',
//         '🕋',
//         '⛲',
//         '⛺',
//         '🌁',
//         '🌃',
//         '🌆',
//         '🌇',
//         '🌉',
//         '🌌',
//         '🎠',
//         '🎡',
//         '🎢',
//         '🚂',
//         '🚃',
//         '🚄',
//         '🚅',
//         '🚆',
//         '🚇',
//         '🚈',
//         '🚉',
//         '🚊',
//         '🚋',
//       ],
//     },
//     {
//       'name': 'Objects',
//       'icon': Icons.lightbulb,
//       'emojis': [
//         '⌚',
//         '📱',
//         '💻',
//         '🖥️',
//         '🖨️',
//         '⌨️',
//         '🖱️',
//         '💽',
//         '💾',
//         '💿',
//         '📀',
//         '📼',
//         '📷',
//         '📸',
//         '📹',
//         '🎥',
//         '📺',
//         '📻',
//         '🎙️',
//         '🎚️',
//         '🎛️',
//         '⏱️',
//         '⏲️',
//         '⏰',
//         '🕰️',
//         '⌛',
//         '⏳',
//         '📡',
//         '🔋',
//         '🔌',
//         '💡',
//         '🔦',
//         '🕯️',
//         '🧯',
//         '🛢️',
//         '💸',
//         '💵',
//         '💴',
//         '💶',
//         '💷',
//         '💰',
//         '💳',
//         '🧾',
//         '🧮',
//         '🪙',
//         '🧰',
//         '🪛',
//         '🧲',
//         '🪜',
//         '⚖️',
//         '🧪',
//         '🧫',
//         '🧬',
//         '🩺',
//         '💊',
//         '💉',
//         '🩸',
//         '🩹',
//         '🩼',
//         '🦠',
//         '🧴',
//         '🧹',
//         '🧺',
//         '🧻',
//         '🧼',
//         '🪣',
//         '🧽',
//         '🧯',
//         '🛒',
//         '🚪',
//         '🪞',
//         '🪟',
//         '🪑',
//         '🛋️',
//         '🛏️',
//         '🛌',
//         '🪆',
//         '🪞',
//         '🪤',
//         '🪄',
//         '💈',
//         '🪒',
//         '🧷',
//         '🧵',
//         '🪡',
//         '🧶',
//         '👓',
//         '🕶️',
//         '🥽',
//         '🥼',
//         '🌂',
//         '☂️',
//         '🧳',
//         '⛱️',
//         '🪁',
//         '🎈',
//         '🎉',
//         '🎊',
//         '🎀',
//         '🎁',
//         '🪄',
//         '🧧',
//         '✉️',
//         '📩',
//         '📤',
//         '📥',
//         '📦',
//         '📫',
//         '📪',
//         '📬',
//         '📭',
//         '🗳️',
//         '🪧',
//         '💌',
//         '📜',
//         '📃',
//         '📄',
//         '📑',
//         '📊',
//         '📈',
//         '📉',
//         '🗒️',
//         '🗓️',
//         '📆',
//         '📅',
//         '🗑️',
//         '📇',
//         '📋',
//         '📁',
//         '📂',
//         '🗂️',
//         '🗃️',
//         '🗄️',
//         '🖇️',
//         '📎',
//         '🖊️',
//         '🖋️',
//         '🖌️',
//         '🖍️',
//         '📝',
//         '✏️',
//         '🪶',
//         '✒️',
//         '🔏',
//         '🔐',
//         '🔒',
//         '🔓',
//         '🗝️',
//         '🔑',
//       ],
//     },
//     {
//       'name': 'Symbols',
//       'icon': Icons.favorite,
//       'emojis': [
//         '❤️',
//         '🧡',
//         '💛',
//         '💚',
//         '💙',
//         '💜',
//         '🖤',
//         '🤍',
//         '🤎',
//         '💔',
//         '❣️',
//         '💕',
//         '💞',
//         '💓',
//         '💗',
//         '💖',
//         '💘',
//         '💝',
//         '💟',
//         '☮️',
//         '✝️',
//         '☪️',
//         '🕉️',
//         '☸️',
//         '✡️',
//         '🔯',
//         '🕎',
//         '☯️',
//         '☦️',
//         '🛐',
//         '⛎',
//         '♈',
//         '♉',
//         '♊',
//         '♋',
//         '♌',
//         '♍',
//         '♎',
//         '♏',
//         '♐',
//         '♑',
//         '♒',
//         '♓',
//         '🆔',
//         '⚛️',
//         '⚕️',
//         '☢️',
//         '☣️',
//         '📴',
//         '📳',
//         '🆚',
//         '🈁',
//         '🈶',
//         '🈹',
//         '🈷️',
//         '🈸',
//         '🈯',
//         '🈲',
//         '🅰️',
//         '🅱️',
//         '🆎',
//         '🆑',
//         '🆒',
//         '🆓',
//         '🆕',
//         '🆖',
//         '🆗',
//         '🆘',
//         '🆙',
//         '🆚',
//         '🈁',
//         '🈹',
//         '🈷️',
//         '🈶',
//         '🈯',
//         '🈲',
//         '🈸',
//         '🈴',
//         '🈳',
//         '🈵',
//         '💯',
//         '🔢',
//         '🔣',
//         '🔤',
//         '🔠',
//         '🔡',
//         '🔢',
//         '🔣',
//         '🔤',
//         '🔡',
//         '🔠',
//         '🔤',
//         '🅰️',
//         '🅱️',
//         '🆎',
//         '🆑',
//         '🆒',
//         '🆓',
//         '🆕',
//         '🆖',
//         '🆗',
//         '🆘',
//         '🆙',
//         '🆚',
//       ],
//     },
//     {
//       'name': 'Flags',
//       'icon': Icons.flag,
//       'emojis': [
//         '🏁',
//         '🚩',
//         '🎌',
//         '🏴',
//         '🏳️',
//         '🏳️‍🌈',
//         '🏳️‍⚧️',
//         '🏴‍☠️',
//         '🇮🇳',
//         '🇺🇸',
//         '🇬🇧',
//         '🇨🇦',
//         '🇦🇺',
//         '🇫🇷',
//         '🇩🇪',
//         '🇮🇹',
//         '🇯🇵',
//         '🇨🇳',
//         '🇰🇷',
//         '🇧🇷',
//         '🇷🇺',
//         '🇪🇸',
//         '🇸🇦',
//         '🇲🇽',
//         '🇳🇱',
//         '🇸🇪',
//         '🇳🇴',
//         '🇩🇰',
//         '🇫🇮',
//         '🇨🇭',
//         '🇦🇪',
//         '🇸🇬',
//         '🇮🇱',
//         '🇹🇷',
//         '🇹🇭',
//         '🇮🇩',
//         '🇲🇾',
//         '🇵🇭',
//         '🇵🇰',
//         '🇧🇩',
//         '🇱🇰',
//         '🇳🇵',
//         '🇮🇷',
//         '🇪🇬',
//         '🇿🇦',
//         '🇳🇬',
//         '🇺🇦',
//         '🇵🇱',
//         '🇨🇭',
//         '🇨🇴',
//         '🇦🇷',
//         '🇨🇱',
//         '🇵🇪',
//         '🇻🇪',
//         '🇳🇿',
//         '🇵🇹',
//         '🇨🇿',
//         '🇸🇰',
//         '🇮🇪',
//         '🇬🇷',
//         '🇭🇺',
//         '🇮🇸',
//         '🇲🇹',
//         '🇲🇨',
//         '🇱🇺',
//         '🇱🇮',
//         '🇱🇻',
//         '🇪🇪',
//         '🇱🇹',
//         '🇷🇴',
//         '🇧🇬',
//         '🇷🇸',
//         '🇭🇷',
//         '🇸🇮',
//         '🇧🇦',
//         '🇲🇪',
//         '🇦🇱',
//         '🇲🇰',
//         '🇹🇳',
//         '🇲🇦',
//         '🇰🇪',
//         '🇹🇿',
//         '🇺🇬',
//         '🇬🇭',
//         '🇨🇮',
//         '🇨🇩',
//         '🇿🇲',
//         '🇿🇼',
//         '🇧🇼',
//         '🇲🇿',
//       ],
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _focusNode.requestFocus();
//     _voiceAnimationController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 1000),
//     )..repeat(reverse: true);
//     _predictionController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 300),
//     );
//     _textController.addListener(() {
//       setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _textController.dispose();
//     _focusNode.dispose();
//     _voiceAnimationController.dispose();
//     _predictionController.dispose();
//     super.dispose();
//   }

//   void _insertText(String text) {
//     final currentText = _textController.text;
//     final selection = _textController.selection;
//     final newText = currentText.replaceRange(
//       selection.start,
//       selection.end,
//       text,
//     );
//     _textController.value = _textController.value.copyWith(
//       text: newText,
//       selection: TextSelection.collapsed(offset: selection.start + text.length),
//     );
//     HapticFeedback.lightImpact();
//   }

//   void _backspace() {
//     final currentText = _textController.text;
//     final selection = _textController.selection;
//     if (selection.start > 0) {
//       final newText = currentText.replaceRange(
//         selection.start - 1,
//         selection.start,
//         '',
//       );
//       _textController.value = _textController.value.copyWith(
//         text: newText,
//         selection: TextSelection.collapsed(offset: selection.start - 1),
//       );
//       HapticFeedback.lightImpact();
//     }
//   }

//   void _insertNewLine() {
//     _insertText('\n');
//     HapticFeedback.lightImpact();
//   }

//   void _toggleCase() {
//     setState(() {
//       _isUpperCase = !_isUpperCase;
//     });
//     HapticFeedback.mediumImpact();
//   }

//   void _toggleSymbols() {
//     setState(() {
//       _isSymbols = !_isSymbols;
//       _isSecondarySymbols = false;
//     });
//     HapticFeedback.mediumImpact();
//   }

//   void _toggleSecondarySymbols() {
//     setState(() {
//       _isSecondarySymbols = !_isSecondarySymbols;
//     });
//     HapticFeedback.mediumImpact();
//   }

//   void _toggleLanguage() {
//     setState(() {
//       int currentIndex = _languages.indexOf(_currentLanguage);
//       int nextIndex = (currentIndex + 1) % _languages.length;
//       _currentLanguage = _languages[nextIndex];
//     });
//     HapticFeedback.mediumImpact();
//   }

//   void _toggleEmojiPicker() {
//     setState(() {
//       _showEmojiPicker = !_showEmojiPicker;
//       if (_showEmojiPicker) {
//         _isSymbols = false;
//         _isSecondarySymbols = false;
//       }
//     });
//     HapticFeedback.mediumImpact();
//   }

//   void _voiceTyping() {
//     setState(() {
//       _isVoiceTyping = true;
//     });
//     HapticFeedback.heavyImpact();
//     Future.delayed(Duration(seconds: 2), () {
//       if (mounted) {
//         setState(() {
//           _isVoiceTyping = false;
//           _insertText('Hello, this is voice typing. ');
//         });
//       }
//     });
//   }

//   void _selectPrediction(String prediction) {
//     _insertText('$prediction ');
//     _predictionController.forward(from: 0);
//     setState(() {
//       _predictions = ['you', 'the', 'and', 'for'];
//     });
//   }

//   void _copyText() {
//     if (_textController.text.isNotEmpty) {
//       Clipboard.setData(ClipboardData(text: _textController.text));
//       _showSnackBar(
//         'Copied to clipboard',
//         Icons.check_circle_rounded,
//         _getCurrentTheme()['primary'],
//       );
//     }
//   }

//   void _pasteText() async {
//     final data = await Clipboard.getData('text/plain');
//     if (data != null && data.text != null) {
//       _insertText(data.text!);
//       _showSnackBar(
//         'Text pasted',
//         Icons.content_paste_rounded,
//         _getCurrentTheme()['primary'],
//       );
//     }
//   }

//   void _clearText() {
//     _textController.clear();
//     HapticFeedback.mediumImpact();
//   }

//   Map<String, dynamic> _getCurrentTheme() {
//     return _themes[_selectedTheme];
//   }

//   void _showSnackBar(String message, IconData icon, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             Icon(icon, color: Colors.white, size: 20),
//             SizedBox(width: 12),
//             Text(
//               message,
//               style: GoogleFonts.inter(fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         backgroundColor: color,
//         duration: Duration(seconds: 2),
//         margin: EdgeInsets.all(16),
//       ),
//     );
//   }

//   Widget _buildKey(String character, {double width = 1.0}) {
//     final displayChar =
//         _isUpperCase && !_isSymbols && _currentLanguage != 'Tamil'
//         ? character.toUpperCase()
//         : character;
//     final size = MediaQuery.of(context).size;
//     final availableWidth = size.width - 32;
//     final baseKeyWidth = availableWidth / 10;
//     final keyWidth = (baseKeyWidth * width) - 4;
//     final keyHeight = size.height * 0.05;
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     return Container(
//       width: keyWidth,
//       height: keyHeight,
//       margin: EdgeInsets.all(2),
//       child: GestureDetector(
//         onTap: () => _insertText(displayChar),
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 isDark ? Color(0xFF334155) : Colors.white,
//                 isDark ? Color(0xFF1E293B) : Color(0xFFF1F5F9),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(
//               color: isDark
//                   ? Colors.white.withOpacity(0.08)
//                   : Colors.black.withOpacity(0.06),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: currentTheme['primary'].withOpacity(0.1),
//                 blurRadius: 4,
//                 offset: Offset(0, 1),
//               ),
//             ],
//           ),
//           child: Center(
//             child: Text(
//               displayChar,
//               style: TextStyle(
//                 fontFamily: _currentLanguage == 'Tamil'
//                     ? 'NotoSansTamil'
//                     : GoogleFonts.inter().fontFamily,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: isDark ? Colors.white : Color(0xFF0F172A),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildActionKey(
//     IconData icon,
//     VoidCallback onTap, {
//     double width = 1.0,
//     bool isSpecial = false,
//   }) {
//     final size = MediaQuery.of(context).size;
//     final availableWidth = size.width - 32;
//     final baseKeyWidth = availableWidth / 10;
//     final keyWidth = (baseKeyWidth * width) - 4;
//     final keyHeight = size.height * 0.05;
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     return Container(
//       width: keyWidth,
//       height: keyHeight,
//       margin: EdgeInsets.all(2),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: isSpecial
//                 ? LinearGradient(
//                     colors: currentTheme['gradient'],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   )
//                 : LinearGradient(
//                     colors: [
//                       isDark ? Color(0xFF334155) : Color(0xFFF8FAFC),
//                       isDark ? Color(0xFF1E293B) : Color(0xFFE2E8F0),
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(
//               color: isSpecial
//                   ? currentTheme['primary'].withOpacity(0.3)
//                   : (isDark
//                         ? Colors.white.withOpacity(0.08)
//                         : Colors.black.withOpacity(0.06)),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: isSpecial
//                     ? currentTheme['primary'].withOpacity(0.2)
//                     : (isDark
//                           ? Colors.black.withOpacity(0.2)
//                           : Colors.black.withOpacity(0.03)),
//                 blurRadius: isSpecial ? 6 : 2,
//                 offset: Offset(0, 1),
//               ),
//             ],
//           ),
//           child: Center(
//             child: Icon(
//               icon,
//               size: 18,
//               color: isSpecial
//                   ? Colors.white
//                   : (isDark ? Colors.white : currentTheme['primary']),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextActionKey(
//     String label,
//     VoidCallback onTap, {
//     double width = 1.0,
//     bool isSpecial = false,
//   }) {
//     final size = MediaQuery.of(context).size;
//     final availableWidth = size.width - 32;
//     final baseKeyWidth = availableWidth / 10;
//     final keyWidth = (baseKeyWidth * width) - 4;
//     final keyHeight = size.height * 0.05;
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     return Container(
//       width: keyWidth,
//       height: keyHeight,
//       margin: EdgeInsets.all(2),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: isSpecial
//                 ? LinearGradient(
//                     colors: currentTheme['gradient'],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   )
//                 : LinearGradient(
//                     colors: [
//                       isDark ? Color(0xFF334155) : Color(0xFFF8FAFC),
//                       isDark ? Color(0xFF1E293B) : Color(0xFFE2E8F0),
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(
//               color: isSpecial
//                   ? currentTheme['primary'].withOpacity(0.3)
//                   : (isDark
//                         ? Colors.white.withOpacity(0.08)
//                         : Colors.black.withOpacity(0.06)),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: isSpecial
//                     ? currentTheme['primary'].withOpacity(0.2)
//                     : (isDark
//                           ? Colors.black.withOpacity(0.2)
//                           : Colors.black.withOpacity(0.03)),
//                 blurRadius: isSpecial ? 6 : 2,
//                 offset: Offset(0, 1),
//               ),
//             ],
//           ),
//           child: Center(
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: isSpecial
//                     ? Colors.white
//                     : (isDark ? Colors.white : currentTheme['primary']),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildToolbarIconButton(
//     IconData icon,
//     String tooltip,
//     VoidCallback onTap,
//   ) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     return Tooltip(
//       message: tooltip,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 4),
//         child: GestureDetector(
//           onTap: onTap,
//           child: Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   isDark ? Color(0xFF334155) : Colors.white,
//                   isDark ? Color(0xFF1E293B) : Color(0xFFF1F5F9),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                 color: isDark
//                     ? Colors.white.withOpacity(0.08)
//                     : Colors.black.withOpacity(0.06),
//                 width: 1,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: currentTheme['primary'].withOpacity(0.1),
//                   blurRadius: 4,
//                   offset: Offset(0, 1),
//                 ),
//               ],
//             ),
//             child: Center(
//               child: Icon(
//                 icon,
//                 size: 20,
//                 color: isDark ? Colors.white : currentTheme['primary'],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildKeyboardRow(List<dynamic> keys, {double widthMultiplier = 1.0}) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 8),
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: keys.map((key) {
//             if (key is String) {
//               return _buildKey(key, width: widthMultiplier);
//             } else if (key is Widget) {
//               return key;
//             } else {
//               return SizedBox.shrink();
//             }
//           }).toList(),
//         ),
//       ),
//     );
//   }

//   // New method to build emoji picker
//   // Replace the _buildEmojiPicker() method with this corrected version:

//   Widget _buildEmojiPicker() {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     final currentCategory = _emojiCategories[_selectedEmojiCategory];

//     return Container(
//       height: MediaQuery.of(context).size.height * 0.4,
//       decoration: BoxDecoration(
//         color: isDark ? Color(0xFF1E293B) : Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//         border: Border(
//           top: BorderSide(
//             color: currentTheme['primary'].withOpacity(0.2),
//             width: 2,
//           ),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: currentTheme['primary'].withOpacity(0.1),
//             blurRadius: 30,
//             offset: Offset(0, -10),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Emoji category tabs - FIXED HEIGHT
//           Container(
//             height: 60, // Increased height to prevent overflow
//             decoration: BoxDecoration(
//               color: isDark ? Color(0xFF334155) : Color(0xFFF8FAFC),
//               border: Border(
//                 bottom: BorderSide(
//                   color: isDark
//                       ? Colors.white.withOpacity(0.08)
//                       : Colors.black.withOpacity(0.05),
//                   width: 1,
//                 ),
//               ),
//             ),
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: _emojiCategories.length,
//               itemBuilder: (context, index) {
//                 final category = _emojiCategories[index];
//                 final isSelected = index == _selectedEmojiCategory;
//                 return GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       _selectedEmojiCategory = index;
//                     });
//                     HapticFeedback.lightImpact();
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       border: Border(
//                         bottom: BorderSide(
//                           color: isSelected
//                               ? currentTheme['primary']
//                               : Colors.transparent,
//                           width: 3,
//                         ),
//                       ),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       mainAxisSize:
//                           MainAxisSize.min, // Added to prevent overflow
//                       children: [
//                         Icon(
//                           category['icon'],
//                           size: 20,
//                           color: isSelected
//                               ? currentTheme['primary']
//                               : (isDark
//                                     ? Colors.white.withOpacity(0.6)
//                                     : Color(0xFF64748B)),
//                         ),
//                         SizedBox(height: 4),
//                         Container(
//                           constraints: BoxConstraints(
//                             maxWidth: 60, // Limit text width
//                           ),
//                           child: Text(
//                             _getShortCategoryName(
//                               category['name'],
//                             ), // Use shortened names
//                             style: GoogleFonts.inter(
//                               fontSize: 10,
//                               fontWeight: FontWeight.w600,
//                               color: isSelected
//                                   ? currentTheme['primary']
//                                   : (isDark
//                                         ? Colors.white.withOpacity(0.6)
//                                         : Color(0xFF64748B)),
//                             ),
//                             textAlign: TextAlign.center,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // Emoji grid
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.all(8),
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 8,
//                   crossAxisSpacing: 8,
//                   mainAxisSpacing: 8,
//                   childAspectRatio: 1.0,
//                 ),
//                 itemCount: currentCategory['emojis'].length,
//                 itemBuilder: (context, index) {
//                   final emoji = currentCategory['emojis'][index];
//                   return GestureDetector(
//                     onTap: () {
//                       _insertText(emoji);
//                       HapticFeedback.lightImpact();
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: isDark ? Color(0xFF334155) : Color(0xFFF1F5F9),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Center(
//                         child: Text(emoji, style: TextStyle(fontSize: 20)),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),

//           // Close button
//           Container(
//             height: 50,
//             decoration: BoxDecoration(
//               color: isDark ? Color(0xFF334155) : Color(0xFFF8FAFC),
//               border: Border(
//                 top: BorderSide(
//                   color: isDark
//                       ? Colors.white.withOpacity(0.08)
//                       : Colors.black.withOpacity(0.05),
//                   width: 1,
//                 ),
//               ),
//             ),
//             child: Row(
//               children: [
//                 _buildTextActionKey(
//                   'ABC',
//                   _toggleEmojiPicker,
//                   width: 1.5,
//                   isSpecial: true,
//                 ),
//                 _buildTextActionKey(
//                   '123', // always show 123
//                   () {
//                     setState(() {
//                       _isSecondarySymbols =
//                           true; // optional: always switch to secondary symbols
//                     });
//                     HapticFeedback.mediumImpact();
//                   },
//                   width: 1.5,
//                   isSpecial: true,
//                 ),

//                 Expanded(
//                   child: _buildActionKey(
//                     Icons.space_bar_rounded,
//                     () => _insertText(' '),
//                     width: 3.0,
//                   ),
//                 ),
//                 _buildActionKey(
//                   Icons.backspace_outlined,
//                   _backspace,
//                   width: 1.5,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Add this helper method to shorten category names for the tabs
//   String _getShortCategoryName(String fullName) {
//     switch (fullName) {
//       case 'Smileys & People':
//         return 'Smileys';
//       case 'Animals & Nature':
//         return 'Animals';
//       case 'Food & Drink':
//         return 'Food';
//       case 'Travel & Places':
//         return 'Travel';
//       default:
//         return fullName.split(' ')[0];
//     }
//   }

//   void _showThemeSelector(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setModalState) {
//             return Container(
//               height: MediaQuery.of(context).size.height * 0.5,
//               decoration: BoxDecoration(
//                 color: isDark ? Color(0xFF1E293B) : Colors.white,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     margin: EdgeInsets.only(top: 12),
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(20),
//                     child: Row(
//                       children: [
//                         Container(
//                           padding: EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: _getCurrentTheme()['gradient'],
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Icon(
//                             Icons.palette_rounded,
//                             color: Colors.white,
//                             size: 24,
//                           ),
//                         ),
//                         SizedBox(width: 12),
//                         Text(
//                           'Choose Your Theme',
//                           style: GoogleFonts.plusJakartaSans(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                             color: isDark ? Colors.white : Color(0xFF0F172A),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     child: GridView.builder(
//                       padding: EdgeInsets.symmetric(horizontal: 20),
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 3,
//                         crossAxisSpacing: 12,
//                         mainAxisSpacing: 12,
//                         childAspectRatio: 1.2,
//                       ),
//                       itemCount: _themes.length,
//                       itemBuilder: (context, index) {
//                         final theme = _themes[index];
//                         final isSelected = index == _selectedTheme;
//                         return GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               _selectedTheme = index;
//                             });
//                             Navigator.pop(context);
//                             HapticFeedback.mediumImpact();
//                           },
//                           child: AnimatedContainer(
//                             duration: Duration(milliseconds: 300),
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: theme['gradient'],
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                               ),
//                               borderRadius: BorderRadius.circular(16),
//                               border: Border.all(
//                                 color: isSelected
//                                     ? Colors.white
//                                     : Colors.transparent,
//                                 width: 3,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: theme['primary'].withOpacity(0.3),
//                                   blurRadius: 8,
//                                   offset: Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: Stack(
//                               children: [
//                                 Positioned(
//                                   bottom: 12,
//                                   left: 12,
//                                   child: Text(
//                                     theme['name'],
//                                     style: GoogleFonts.inter(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w700,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                 ),
//                                 if (isSelected)
//                                   Positioned(
//                                     top: 8,
//                                     right: 8,
//                                     child: Container(
//                                       padding: EdgeInsets.all(4),
//                                       decoration: BoxDecoration(
//                                         color: Colors.white,
//                                         shape: BoxShape.circle,
//                                       ),
//                                       child: Icon(
//                                         Icons.check_rounded,
//                                         size: 16,
//                                         color: theme['primary'],
//                                       ),
//                                     ),
//                                   ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   void _showSettings(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setModalState) {
//             return Container(
//               height: MediaQuery.of(context).size.height * 0.6,
//               decoration: BoxDecoration(
//                 color: isDark ? Color(0xFF1E293B) : Colors.white,
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     margin: EdgeInsets.only(top: 12),
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.all(20),
//                     child: Row(
//                       children: [
//                         Container(
//                           padding: EdgeInsets.all(12),
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               colors: currentTheme['gradient'],
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Icon(
//                             Icons.settings_rounded,
//                             color: Colors.white,
//                             size: 24,
//                           ),
//                         ),
//                         SizedBox(width: 12),
//                         Text(
//                           'Keyboard Settings',
//                           style: GoogleFonts.plusJakartaSans(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                             color: isDark ? Colors.white : Color(0xFF0F172A),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     child: ListView(
//                       padding: EdgeInsets.symmetric(horizontal: 20),
//                       children: [
//                         _buildSettingsItem(
//                           'Language',
//                           _currentLanguage,
//                           Icons.language_rounded,
//                           () => _showLanguageSelector(context, setModalState),
//                         ),
//                         _buildSettingsItem(
//                           'Haptic Feedback',
//                           'Enabled',
//                           Icons.vibration_rounded,
//                           () {},
//                         ),
//                         _buildSettingsItem(
//                           'Sound Effects',
//                           'Enabled',
//                           Icons.volume_up_rounded,
//                           () {},
//                         ),
//                         _buildSettingsItem(
//                           'Auto-correction',
//                           'Enabled',
//                           Icons.auto_fix_high_rounded,
//                           () {},
//                         ),
//                         _buildSettingsItem(
//                           'Keyboard Height',
//                           'Medium',
//                           Icons.height_rounded,
//                           () {},
//                         ),
//                         _buildSettingsItem(
//                           'Theme',
//                           _themes[_selectedTheme]['name'],
//                           Icons.palette_rounded,
//                           () {
//                             Navigator.pop(context);
//                             _showThemeSelector(context);
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _buildSettingsItem(
//     String title,
//     String value,
//     IconData icon,
//     VoidCallback onTap,
//   ) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     return Container(
//       margin: EdgeInsets.only(bottom: 12),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(16),
//           child: Container(
//             padding: EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: isDark ? Color(0xFF334155) : Color(0xFFF8FAFC),
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(
//                 color: isDark
//                     ? Colors.white.withOpacity(0.08)
//                     : Colors.black.withOpacity(0.06),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   padding: EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(colors: currentTheme['gradient']),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Icon(icon, color: Colors.white, size: 20),
//                 ),
//                 SizedBox(width: 16),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: GoogleFonts.inter(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: isDark ? Colors.white : Color(0xFF0F172A),
//                         ),
//                       ),
//                       SizedBox(height: 4),
//                       Text(
//                         value,
//                         style: GoogleFonts.inter(
//                           fontSize: 14,
//                           color: isDark
//                               ? Colors.white.withOpacity(0.6)
//                               : Color(0xFF64748B),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Icon(
//                   Icons.arrow_forward_ios_rounded,
//                   size: 16,
//                   color: isDark
//                       ? Colors.white.withOpacity(0.5)
//                       : Color(0xFF64748B),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   void _showLanguageSelector(BuildContext context, StateSetter setModalState) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final currentTheme = _getCurrentTheme();
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return Container(
//           height: MediaQuery.of(context).size.height * 0.5,
//           decoration: BoxDecoration(
//             color: isDark ? Color(0xFF1E293B) : Colors.white,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//           ),
//           child: Column(
//             children: [
//               Container(
//                 margin: EdgeInsets.only(top: 12),
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsets.all(20),
//                 child: Row(
//                   children: [
//                     Container(
//                       padding: EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: currentTheme['gradient'],
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Icon(
//                         Icons.language_rounded,
//                         color: Colors.white,
//                         size: 24,
//                       ),
//                     ),
//                     SizedBox(width: 12),
//                     Text(
//                       'Select Language',
//                       style: GoogleFonts.plusJakartaSans(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: isDark ? Colors.white : Color(0xFF0F172A),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: ListView.builder(
//                   padding: EdgeInsets.symmetric(horizontal: 20),
//                   itemCount: _languages.length,
//                   itemBuilder: (context, index) {
//                     final language = _languages[index];
//                     final isSelected = language == _currentLanguage;
//                     return Container(
//                       margin: EdgeInsets.only(bottom: 8),
//                       child: Material(
//                         color: Colors.transparent,
//                         child: InkWell(
//                           onTap: () {
//                             setModalState(() {
//                               _currentLanguage = language;
//                             });
//                             setState(() {
//                               _currentLanguage = language;
//                             });
//                             Navigator.pop(context);
//                             HapticFeedback.mediumImpact();
//                           },
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: EdgeInsets.all(16),
//                             decoration: BoxDecoration(
//                               color: isSelected
//                                   ? currentTheme['primary'].withOpacity(0.1)
//                                   : (isDark
//                                         ? Color(0xFF334155)
//                                         : Color(0xFFF8FAFC)),
//                               borderRadius: BorderRadius.circular(12),
//                               border: Border.all(
//                                 color: isSelected
//                                     ? currentTheme['primary']
//                                     : Colors.transparent,
//                                 width: 2,
//                               ),
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   Icons.translate_rounded,
//                                   color: isSelected
//                                       ? currentTheme['primary']
//                                       : (isDark
//                                             ? Colors.white.withOpacity(0.6)
//                                             : Color(0xFF64748B)),
//                                 ),
//                                 SizedBox(width: 12),
//                                 Expanded(
//                                   child: Text(
//                                     language,
//                                     style: GoogleFonts.inter(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                       color: isSelected
//                                           ? currentTheme['primary']
//                                           : (isDark
//                                                 ? Colors.white
//                                                 : Color(0xFF0F172A)),
//                                     ),
//                                   ),
//                                 ),
//                                 if (isSelected)
//                                   Icon(
//                                     Icons.check_circle_rounded,
//                                     color: currentTheme['primary'],
//                                   ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               SizedBox(height: 20),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildTextAction(IconData icon, VoidCallback onTap, String label) {
//     final currentTheme = _getCurrentTheme();
//     return Tooltip(
//       message: label,
//       child: Container(
//         margin: EdgeInsets.symmetric(horizontal: 4),
//         decoration: BoxDecoration(
//           color: currentTheme['primary'].withOpacity(0.1),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: IconButton(
//           icon: Icon(icon, size: 18, color: currentTheme['primary']),
//           onPressed: onTap,
//           padding: EdgeInsets.all(8),
//           constraints: BoxConstraints(),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final size = MediaQuery.of(context).size;
//     final isSmallDevice = size.width < 360;
//     final currentTheme = _getCurrentTheme();
//     final horizontalPadding = 16.0;
//     final headerFontSize = isSmallDevice ? 18.0 : 20.0;
//     final titleFontSize = isSmallDevice ? 26.0 : 32.0;
//     final backgroundColor = isDark ? Color(0xFF0F172A) : Color(0xFFF8FAFC);
//     final surfaceColor = isDark ? Color(0xFF1E293B) : Colors.white;
//     final textColor = isDark ? Colors.white : Color(0xFF0F172A);
//     final subtextColor = isDark
//         ? Colors.white.withOpacity(0.6)
//         : Color(0xFF64748B);

//     // Number row for English and symbol layouts
//     final List<String> numberRow = [
//       '1',
//       '2',
//       '3',
//       '4',
//       '5',
//       '6',
//       '7',
//       '8',
//       '9',
//       '0',
//     ];

//     final List<List<dynamic>> alphaLayout = [
//       ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'],
//       ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'],
//       [
//         _buildActionKey(
//           _isUpperCase
//               ? Icons.keyboard_capslock_rounded
//               : Icons.keyboard_arrow_up_rounded,
//           _toggleCase,
//           width: 1.5,
//         ),
//         'z',
//         'x',
//         'c',
//         'v',
//         'b',
//         'n',
//         'm',
//         _buildActionKey(Icons.backspace_outlined, _backspace, width: 1.5),
//       ],
//     ];

//     // Primary symbol layout – the "123" page
//     final List<List<dynamic>> primarySymbolLayout = [
//       ['!', '@', '#', '\$', '%', '^', '&', '*'], // Common symbols
//       ['(', ')', '-', '_', '=', '+', '/', '?'], // Brackets & math
//       [':', ';', '"', '\'', ',', '.', '<', '>'], // Punctuation
//     ];

//     // Secondary symbol layout – the "#+ =" page
//     final List<List<dynamic>> secondarySymbolLayout = [
//       ['~', '`', '|', '\\', '[', ']', '{', '}'], // Programming & text
//       ['+', '=', '£', '€', '¥', '¢', '§', '°'], // Currency & degree
//       ['√', 'π', '÷', '×', 'µ', '¶', '©', '®'], // Math & copyright
//     ];

//     // Tamil keyboard layout
//     final List<List<dynamic>> tamilLayout = [
//       ['அ', 'ஆ', 'இ', 'க', 'ங', 'ச', 'ஞ', 'ட', 'ண'],
//       ['ஈ', 'உ', 'ஊ', 'த', 'ந', 'ப', 'ம', 'ய', 'ர'],
//       ['எ', 'ஏ', 'ஐ', 'ல', 'வ', 'ழ', 'ள', 'ற', 'ன'],
//       [
//         'ஒ',
//         'ஓ',
//         'ஔ',
//         'ஜ',
//         'ஷ',
//         'ஸ',
//         'ஹ',
//         'க்ஷ',
//         _buildActionKey(Icons.backspace_outlined, _backspace, width: 1.2),
//       ],
//     ];

//     // Determine current layout
//     final currentLayout = _currentLanguage == 'Tamil'
//         ? tamilLayout
//         : (_isSymbols
//               ? (_isSecondarySymbols
//                     ? secondarySymbolLayout
//                     : primarySymbolLayout)
//               : alphaLayout);

//     final widthMultiplier = _currentLanguage == 'Tamil'
//         ? 10.0 / 9.0
//         : (_isSymbols ? 10.0 / 8.0 : 1.0);

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Modern App Bar
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               decoration: BoxDecoration(
//                 color: surfaceColor,
//                 border: Border(
//                   bottom: BorderSide(
//                     color: isDark
//                         ? Colors.white.withOpacity(0.08)
//                         : Colors.black.withOpacity(0.05),
//                     width: 1,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: currentTheme['gradient'],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: currentTheme['primary'].withOpacity(0.3),
//                           blurRadius: 8,
//                           offset: Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: IconButton(
//                       icon: Icon(
//                         Icons.arrow_back_rounded,
//                         color: Colors.white,
//                         size: 22,
//                       ),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Smart Keyboard',
//                           style: GoogleFonts.plusJakartaSans(
//                             fontSize: headerFontSize,
//                             fontWeight: FontWeight.bold,
//                             color: textColor,
//                             letterSpacing: -0.5,
//                           ),
//                         ),
//                         Text(
//                           _currentLanguage,
//                           style: GoogleFonts.inter(
//                             fontSize: 12,
//                             color: currentTheme['primary'],
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: currentTheme['primary'].withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: IconButton(
//                       icon: Icon(
//                         Icons.palette_rounded,
//                         color: currentTheme['primary'],
//                         size: 22,
//                       ),
//                       onPressed: () => _showThemeSelector(context),
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                   Container(
//                     decoration: BoxDecoration(
//                       color: currentTheme['primary'].withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: IconButton(
//                       icon: Icon(
//                         Icons.settings_rounded,
//                         color: currentTheme['primary'],
//                         size: 22,
//                       ),
//                       onPressed: () => _showSettings(context),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Text Input Area
//             Expanded(
//               child: SingleChildScrollView(
//                 physics: BouncingScrollPhysics(),
//                 child: Padding(
//                   padding: EdgeInsets.all(horizontalPadding),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(height: 20),
//                       ShaderMask(
//                         shaderCallback: (bounds) => LinearGradient(
//                           colors: currentTheme['gradient'],
//                         ).createShader(bounds),
//                         child: Text(
//                           'Type Something\nAmazing',
//                           style: GoogleFonts.plusJakartaSans(
//                             fontSize: titleFontSize,
//                             fontWeight: FontWeight.w900,
//                             color: Colors.white,
//                             height: 1.2,
//                             letterSpacing: -1,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 12),
//                       Text(
//                         'Smart predictions • Voice input • Multi-language • Emoji',
//                         style: GoogleFonts.inter(
//                           fontSize: 14,
//                           color: subtextColor,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       SizedBox(height: 24),
//                       Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               currentTheme['primary'].withOpacity(0.03),
//                               currentTheme['secondary'].withOpacity(0.03),
//                             ],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(20),
//                           border: Border.all(
//                             color: currentTheme['primary'].withOpacity(0.2),
//                             width: 2,
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: currentTheme['primary'].withOpacity(0.1),
//                               blurRadius: 20,
//                               offset: Offset(0, 8),
//                             ),
//                           ],
//                         ),
//                         child: Column(
//                           children: [
//                             TextField(
//                               controller: _textController,
//                               focusNode: _focusNode,
//                               maxLines: null,
//                               minLines: 4,
//                               decoration: InputDecoration(
//                                 border: InputBorder.none,
//                                 hintText: 'Start typing something amazing...',
//                                 hintStyle: GoogleFonts.inter(
//                                   color: subtextColor.withOpacity(0.5),
//                                   fontSize: 16,
//                                 ),
//                                 contentPadding: EdgeInsets.all(20),
//                               ),
//                               style: TextStyle(
//                                 fontFamily: _currentLanguage == 'Tamil'
//                                     ? 'NotoSansTamil'
//                                     : GoogleFonts.inter().fontFamily,
//                                 color: textColor,
//                                 fontSize: 17,
//                                 height: 1.5,
//                               ),
//                             ),
//                             if (_textController.text.isNotEmpty)
//                               Container(
//                                 decoration: BoxDecoration(
//                                   border: Border(
//                                     top: BorderSide(
//                                       color: currentTheme['primary']
//                                           .withOpacity(0.1),
//                                       width: 1,
//                                     ),
//                                   ),
//                                 ),
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.end,
//                                   children: [
//                                     _buildTextAction(
//                                       Icons.content_copy_rounded,
//                                       _copyText,
//                                       'Copy',
//                                     ),
//                                     _buildTextAction(
//                                       Icons.content_paste_rounded,
//                                       _pasteText,
//                                       'Paste',
//                                     ),
//                                     _buildTextAction(
//                                       Icons.clear_rounded,
//                                       _clearText,
//                                       'Clear',
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       if (_predictions.isNotEmpty)
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Container(
//                                   padding: EdgeInsets.all(6),
//                                   decoration: BoxDecoration(
//                                     gradient: LinearGradient(
//                                       colors: currentTheme['gradient'],
//                                     ),
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Icon(
//                                     Icons.auto_awesome_rounded,
//                                     size: 14,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 SizedBox(width: 8),
//                                 Text(
//                                   'Smart Suggestions',
//                                   style: GoogleFonts.inter(
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w700,
//                                     color: textColor,
//                                     letterSpacing: 0.5,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 12),
//                             Container(
//                               height: 44,
//                               child: ListView.builder(
//                                 scrollDirection: Axis.horizontal,
//                                 physics: BouncingScrollPhysics(),
//                                 itemCount: _predictions.length,
//                                 itemBuilder: (context, index) {
//                                   return Container(
//                                     margin: EdgeInsets.only(right: 10),
//                                     child: Material(
//                                       color: Colors.transparent,
//                                       child: InkWell(
//                                         onTap: () => _selectPrediction(
//                                           _predictions[index],
//                                         ),
//                                         borderRadius: BorderRadius.circular(22),
//                                         child: Container(
//                                           padding: EdgeInsets.symmetric(
//                                             horizontal: 20,
//                                             vertical: 10,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             gradient: LinearGradient(
//                                               colors: [
//                                                 currentTheme['primary']
//                                                     .withOpacity(0.1),
//                                                 currentTheme['secondary']
//                                                     .withOpacity(0.1),
//                                               ],
//                                             ),
//                                             borderRadius: BorderRadius.circular(
//                                               22,
//                                             ),
//                                             border: Border.all(
//                                               color: currentTheme['primary']
//                                                   .withOpacity(0.3),
//                                               width: 1.5,
//                                             ),
//                                           ),
//                                           child: Row(
//                                             children: [
//                                               Text(
//                                                 _predictions[index],
//                                                 style: GoogleFonts.inter(
//                                                   fontSize: 14,
//                                                   fontWeight: FontWeight.w600,
//                                                   color:
//                                                       currentTheme['primary'],
//                                                 ),
//                                               ),
//                                               SizedBox(width: 6),
//                                               Icon(
//                                                 Icons.arrow_forward_rounded,
//                                                 size: 14,
//                                                 color: currentTheme['primary'],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ],
//                         ),
//                       SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             // Top Toolbar Row - Updated to include emoji button
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               decoration: BoxDecoration(
//                 color: surfaceColor,
//                 border: Border(
//                   bottom: BorderSide(
//                     color: isDark
//                         ? Colors.white.withOpacity(0.08)
//                         : Colors.black.withOpacity(0.05),
//                     width: 1,
//                   ),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _buildToolbarIconButton(
//                     Icons.settings_rounded,
//                     'Settings',
//                     () => _showSettings(context),
//                   ),
//                   _buildToolbarIconButton(
//                     Icons.content_paste_rounded,
//                     'Clipboard',
//                     _pasteText,
//                   ),
//                   _buildToolbarIconButton(
//                     Icons.emoji_emotions_rounded,
//                     'Emoji',
//                     _toggleEmojiPicker, // Updated to use the new function
//                   ),
//                   _buildToolbarIconButton(
//                     Icons.mic_rounded,
//                     'Voice Typing',
//                     _voiceTyping,
//                   ),
//                   _buildToolbarIconButton(
//                     Icons.language_rounded,
//                     'Change Language',
//                     _toggleLanguage,
//                   ),
//                 ],
//               ),
//             ),

//             // Show emoji picker or regular keyboard
//             if (_showEmojiPicker)
//               _buildEmojiPicker()
//             else
//               // Custom Keyboard
//               Container(
//                 decoration: BoxDecoration(
//                   color: surfaceColor,
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//                   border: Border(
//                     top: BorderSide(
//                       color: currentTheme['primary'].withOpacity(0.2),
//                       width: 2,
//                     ),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: currentTheme['primary'].withOpacity(0.1),
//                       blurRadius: 30,
//                       offset: Offset(0, -10),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   children: [
//                     SizedBox(height: 8),
//                     SizedBox(
//                       height: size.height * 0.05 * 4 + 16,
//                       child: Column(
//                         children: [
//                           if (_currentLanguage != 'Tamil')
//                             _buildKeyboardRow(
//                               numberRow.map((char) => _buildKey(char)).toList(),
//                               widthMultiplier: 1.0,
//                             ),
//                           Expanded(
//                             child: Column(
//                               children: currentLayout.map((row) {
//                                 return _buildKeyboardRow(
//                                   row.map((item) {
//                                     if (item is Widget) {
//                                       return item;
//                                     } else {
//                                       return _buildKey(
//                                         item,
//                                         width: widthMultiplier,
//                                       );
//                                     }
//                                   }).toList(),
//                                   widthMultiplier: widthMultiplier,
//                                 );
//                               }).toList(),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // Bottom Action Row
//                     Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       child: Row(
//                         children: _isSymbols
//                             ? [
//                                 _buildTextActionKey(
//                                   'ABC',
//                                   _toggleSymbols,
//                                   width: 1.5,
//                                   isSpecial: true,
//                                 ),
//                                 _buildTextActionKey(
//                                   _isSecondarySymbols ? '123' : '#+=',
//                                   () {
//                                     setState(() {
//                                       _isSecondarySymbols =
//                                           !_isSecondarySymbols;
//                                     });
//                                     HapticFeedback.mediumImpact();
//                                   },
//                                   width: 1.5,
//                                   isSpecial: true,
//                                 ),
//                                 Expanded(
//                                   child: _buildActionKey(
//                                     Icons.space_bar_rounded,
//                                     () => _insertText(' '),
//                                     width: 3.0,
//                                   ),
//                                 ),

//                                 _buildActionKey(
//                                   Icons.keyboard_return_rounded,
//                                   _insertNewLine,
//                                   width: 1.5,
//                                 ),
//                                 _buildActionKey(
//                                   Icons.search_rounded,
//                                   () {
//                                     _showSnackBar(
//                                       'Search functionality',
//                                       Icons.search_rounded,
//                                       currentTheme['primary'],
//                                     );
//                                   },
//                                   width: 1.5,
//                                   isSpecial: true,
//                                 ),
//                               ]
//                             : [
//                                 _buildTextActionKey(
//                                   _isSymbols ? 'ABC' : '123',
//                                   _toggleSymbols,
//                                   width: 1.5,
//                                   isSpecial: true,
//                                 ),
//                                 if (!_isSymbols)
//                                   _buildActionKey(
//                                     Icons.language_rounded,
//                                     _toggleLanguage,
//                                     width: 1.5,
//                                     isSpecial: true,
//                                   ),
//                                 Expanded(
//                                   child: _buildActionKey(
//                                     Icons.space_bar_rounded,
//                                     () => _insertText(' '),
//                                     width: _isSymbols ? 4.0 : 3.5,
//                                   ),
//                                 ),
//                                 _buildTextActionKey(
//                                   '.',
//                                   () => _insertText('.'),
//                                   width: 1.5,
//                                   isSpecial: false,
//                                 ),
//                                 _buildActionKey(
//                                   Icons.search_rounded,
//                                   () {
//                                     _showSnackBar(
//                                       'Search functionality',
//                                       Icons.search_rounded,
//                                       currentTheme['primary'],
//                                     );
//                                   },
//                                   width: 1.5,
//                                   isSpecial: true,
//                                 ),
//                               ],
//                       ),
//                     ),

//                     // Voice Typing Indicator
//                     if (_isVoiceTyping)
//                       AnimatedBuilder(
//                         animation: _voiceAnimationController,
//                         builder: (context, child) {
//                           return Container(
//                             padding: EdgeInsets.symmetric(vertical: 12),
//                             decoration: BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: currentTheme['gradient'],
//                               ),
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   padding: EdgeInsets.all(8),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white.withOpacity(0.2),
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: Icon(
//                                     Icons.mic_rounded,
//                                     color: Colors.white,
//                                     size: 20,
//                                   ),
//                                 ),
//                                 SizedBox(width: 12),
//                                 Text(
//                                   'Listening...',
//                                   style: GoogleFonts.inter(
//                                     fontSize: 16,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w700,
//                                   ),
//                                 ),
//                                 SizedBox(width: 8),
//                                 ...List.generate(3, (index) {
//                                   return Container(
//                                     margin: EdgeInsets.symmetric(horizontal: 2),
//                                     width: 4,
//                                     height:
//                                         4 +
//                                         (_voiceAnimationController.value *
//                                             12 *
//                                             ((index + 1) / 3)),
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.circular(2),
//                                     ),
//                                   );
//                                 }),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//                     SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
