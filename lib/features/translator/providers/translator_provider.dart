// lib/features/translator/providers/translator_provider.dart
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import '../data/translator_repository.dart';

final translatorRepositoryProvider = Provider<TranslatorRepository>((ref) {
  return TranslatorRepository();
});

final translatorNotifierProvider =
    StateNotifierProvider<TranslatorNotifier, TranslatorState>((ref) {
      final repo = ref.watch(translatorRepositoryProvider);
      return TranslatorNotifier(repo);
    });

class TranslatorState {
  final String translatedText;
  final bool isLoading;
  final String? error;

  TranslatorState({
    this.translatedText = '',
    this.isLoading = false,
    this.error,
  });

  TranslatorState copyWith({
    String? translatedText,
    bool? isLoading,
    String? error,
  }) {
    return TranslatorState(
      translatedText: translatedText ?? this.translatedText,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class TranslatorNotifier extends StateNotifier<TranslatorState> {
  final TranslatorRepository _repository;

  TranslatorNotifier(this._repository) : super(TranslatorState());

  Future<void> translate(
    String text,
    String sourceLang,
    String targetLang,
  ) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _repository.translate(
        text: text,
        sourceLang: sourceLang,
        targetLang: targetLang,
      );
      state = state.copyWith(translatedText: result, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }
}
