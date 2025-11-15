// lib/features/translator/data/translator_repository.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class TranslatorRepository {
  final String baseUrl;

  TranslatorRepository({
    this.baseUrl = 'https://nicely-unsated-brendon.ngrok-free.dev/translate',
  });

  Future<String> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    final uri = Uri.parse(baseUrl);
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'text': text,
        'source_lang': sourceLang,
        'target_lang': targetLang,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['translated_text'];
    } else {
      throw Exception('Translation failed');
    }
  }
}
