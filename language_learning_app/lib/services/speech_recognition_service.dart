import 'package:speech_to_text/speech_to_text.dart';

class SpeechRecognitionService {
  final SpeechToText _speech = SpeechToText();
  bool _isInitialized = false;
  bool _isListening = false;

  bool get isListening => _isListening;

  Future<bool> initialize() async {
    if (_isInitialized) return true;

    _isInitialized = await _speech.initialize(
      onError: (error) => print('Speech recognition error: $error'),
      onStatus: (status) => print('Speech recognition status: $status'),
    );

    return _isInitialized;
  }

  Future<void> startListening({
    required String languageCode,
    required Function(String) onResult,
    Function(double)? onSoundLevel,
  }) async {
    if (!_isInitialized) {
      final success = await initialize();
      if (!success) return;
    }

    if (_isListening) {
      await stopListening();
    }

    final locale = _mapLanguageCode(languageCode);

    _isListening = true;
    await _speech.listen(
      onResult: (result) {
        if (result.finalResult) {
          onResult(result.recognizedWords);
        }
      },
      localeId: locale,
      listenMode: ListenMode.confirmation,
      cancelOnError: true,
      partialResults: false,
      onSoundLevelChange: onSoundLevel,
    );
  }

  Future<void> stopListening() async {
    if (_isListening) {
      await _speech.stop();
      _isListening = false;
    }
  }

  String _mapLanguageCode(String code) {
    switch (code) {
      case 'ru':
        return 'ru_RU';
      case 'zh-HK':
        return 'zh_HK'; // Cantonese
      case 'zh':
        return 'zh_CN'; // Mandarin
      case 'es':
        return 'es_ES';
      case 'en':
        return 'en_US';
      default:
        return 'en_US';
    }
  }

  /// Compare recognized speech with expected text
  /// Returns match percentage (0-100)
  double compareWords(String recognized, String expected) {
    final recognizedLower = recognized.toLowerCase().trim();
    final expectedLower = expected.toLowerCase().trim();

    // Exact match
    if (recognizedLower == expectedLower) {
      return 100.0;
    }

    // Contains the word
    if (recognizedLower.contains(expectedLower) ||
        expectedLower.contains(recognizedLower)) {
      return 85.0;
    }

    // Levenshtein distance for similarity
    final distance = _levenshteinDistance(recognizedLower, expectedLower);
    final maxLength = expectedLower.length;
    final similarity = ((maxLength - distance) / maxLength) * 100;

    return similarity.clamp(0.0, 100.0);
  }

  int _levenshteinDistance(String s1, String s2) {
    final len1 = s1.length;
    final len2 = s2.length;
    final d = List.generate(len1 + 1, (i) => List.filled(len2 + 1, 0));

    for (var i = 0; i <= len1; i++) {
      d[i][0] = i;
    }
    for (var j = 0; j <= len2; j++) {
      d[0][j] = j;
    }

    for (var i = 1; i <= len1; i++) {
      for (var j = 1; j <= len2; j++) {
        final cost = s1[i - 1] == s2[j - 1] ? 0 : 1;
        d[i][j] = [
          d[i - 1][j] + 1,
          d[i][j - 1] + 1,
          d[i - 1][j - 1] + cost,
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return d[len1][len2];
  }

  void dispose() {
    stopListening();
  }
}
