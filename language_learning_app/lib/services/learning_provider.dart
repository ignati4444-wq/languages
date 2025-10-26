import 'package:flutter/foundation.dart';
import '../models/word.dart';
import '../models/learning_session.dart';
import 'word_repository.dart';
import 'tts_service.dart';
import 'speech_recognition_service.dart';
import 'image_service.dart';

class LearningProvider extends ChangeNotifier {
  final WordRepository _wordRepository = WordRepository();
  final TtsService _ttsService = TtsService();
  final SpeechRecognitionService _speechService = SpeechRecognitionService();
  final ImageService _imageService = ImageService();

  LearningSession? _session;
  List<Word> _currentWords = [];
  String _targetLanguage = 'ru';
  String _nativeLanguage = 'en';
  String _selectedCategory = 'All';
  bool _isLoading = false;
  String? _currentImageUrl;
  String _feedbackMessage = '';
  bool _showFeedback = false;

  // Getters
  LearningSession? get session => _session;
  List<Word> get currentWords => _currentWords;
  Word? get currentWord => _session != null && _currentWords.isNotEmpty
      ? _currentWords[_session!.currentIndex % _currentWords.length]
      : null;
  String get targetLanguage => _targetLanguage;
  String get nativeLanguage => _nativeLanguage;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get currentImageUrl => _currentImageUrl;
  String get feedbackMessage => _feedbackMessage;
  bool get showFeedback => _showFeedback;
  bool get isListening => _speechService.isListening;

  List<String> get availableCategories =>
      _wordRepository.getCategories(_targetLanguage);

  Future<void> initialize() async {
    await _ttsService.initialize();
    await _speechService.initialize();
    notifyListeners();
  }

  void setLanguages(String target, String native) {
    _targetLanguage = target;
    _nativeLanguage = native;
    _loadWords();
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _loadWords();
    notifyListeners();
  }

  void _loadWords() {
    _currentWords = _wordRepository.getWordsByLanguage(
      _targetLanguage,
      category: _selectedCategory,
    );
    notifyListeners();
  }

  Future<void> startSession() async {
    _session = LearningSession(
      targetLanguage: _targetLanguage,
      nativeLanguage: _nativeLanguage,
      category: _selectedCategory,
    );
    _loadWords();
    await _loadCurrentImage();
    notifyListeners();
  }

  Future<void> _loadCurrentImage() async {
    if (currentWord?.imageQuery != null) {
      _isLoading = true;
      notifyListeners();

      _currentImageUrl = await _imageService.getImageUrl(currentWord!.imageQuery!);

      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> speakCurrentWord() async {
    if (currentWord != null) {
      await _ttsService.speak(currentWord!.text, _targetLanguage);
    }
  }

  Future<void> startListening() async {
    if (currentWord == null) return;

    await _speechService.startListening(
      languageCode: _targetLanguage,
      onResult: (recognized) => _onSpeechResult(recognized),
    );
    notifyListeners();
  }

  Future<void> stopListening() async {
    await _speechService.stopListening();
    notifyListeners();
  }

  void _onSpeechResult(String recognized) {
    if (currentWord == null) return;

    final similarity = _speechService.compareWords(recognized, currentWord!.text);

    if (similarity >= 75) {
      // Correct pronunciation
      _session!.recordCorrect();
      _feedbackMessage = '✓ Great job! ($similarity% match)';
      _showFeedback = true;
      notifyListeners();

      // Auto-advance after a short delay
      Future.delayed(const Duration(milliseconds: 1500), () {
        nextWord();
      });
    } else if (similarity >= 50) {
      // Close but not quite
      _session!.recordIncorrect();
      _feedbackMessage = '⚠ Close! Try again. ($similarity% match)\nYou said: "$recognized"';
      _showFeedback = true;
      notifyListeners();
    } else {
      // Not close enough
      _session!.recordIncorrect();
      _feedbackMessage = '✗ Not quite. Listen again.\nYou said: "$recognized"';
      _showFeedback = true;
      notifyListeners();
    }
  }

  Future<void> nextWord() async {
    _showFeedback = false;
    _session?.nextWord();
    await _loadCurrentImage();
    await stopListening();
    notifyListeners();
  }

  void skipWord() {
    _showFeedback = false;
    _session?.nextWord();
    _loadCurrentImage();
    notifyListeners();
  }

  String getPhonetics() {
    return currentWord?.getPhonetics(_nativeLanguage) ?? '';
  }

  @override
  void dispose() {
    _ttsService.dispose();
    _speechService.dispose();
    super.dispose();
  }
}
