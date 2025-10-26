import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(0.5); // Slower for language learning
    await _flutterTts.setPitch(1.0);

    _isInitialized = true;
  }

  Future<void> speak(String text, String languageCode) async {
    if (!_isInitialized) await initialize();

    // Map our language codes to TTS language codes
    final ttsLanguageCode = _mapLanguageCode(languageCode);

    await _flutterTts.setLanguage(ttsLanguageCode);
    await _flutterTts.speak(text);
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }

  String _mapLanguageCode(String code) {
    switch (code) {
      case 'ru':
        return 'ru-RU';
      case 'zh-HK':
        return 'zh-HK'; // Cantonese
      case 'zh':
        return 'zh-CN'; // Mandarin
      case 'es':
        return 'es-ES';
      case 'en':
        return 'en-US';
      default:
        return 'en-US';
    }
  }

  void dispose() {
    _flutterTts.stop();
  }
}
