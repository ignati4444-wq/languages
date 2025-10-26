# Language Learning App (Flutter)

A cross-platform mobile app for learning Russian, Cantonese, and Spanish with image support, text-to-speech, and speech recognition.

## Features

### Core Functionality
- **Text-to-Speech (TTS)**: Hear native pronunciation of words
- **Speech Recognition**: Practice pronunciation and get instant feedback
- **Contextual Images**: Visual learning with images for each word
- **Adaptive Phonetics**: Phonetic transcription adapted to your native language
- **Multiple Languages**: Russian, Cantonese, Spanish
- **Progress Tracking**: Track your learning journey with statistics
- **Auto-Advance**: Automatically moves to next word on correct pronunciation

### Language Support
- **Russian (Русский)**: Cyrillic script with transliteration
- **Cantonese (廣東話)**: Traditional Chinese with Jyutping
- **Spanish (Español)**: With pronunciation guides

### Phonetic Adaptation
The app shows phonetic transcriptions adapted to your native language:
- English speakers see: "pree-VYET" for Russian "привет"
- Spanish speakers see: "pri-VYET" for Russian "привет"
- Chinese speakers see: "pǔ-lǐ-wéi-tè" for Russian "привет"

## Screenshots

(Add screenshots here after running the app)

## Prerequisites

### Required Software
1. **Flutter SDK** (3.0.0 or higher)
   - Download: https://flutter.dev/docs/get-started/install
2. **Android Studio** (for Android development)
   - Download: https://developer.android.com/studio
3. **Xcode** (for iOS development, macOS only)
   - Download from Mac App Store

### API Keys (Optional)
For image functionality, you need an Unsplash API key:
1. Sign up at https://unsplash.com/developers
2. Create a new app to get your Access Key
3. Add your key in `lib/services/image_service.dart`:
   ```dart
   static const String _unsplashAccessKey = 'YOUR_KEY_HERE';
   ```

**Note**: The app works without an API key, but will show placeholder images.

## Installation

### 1. Clone the Repository
```bash
cd language_learning_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure API Key (Optional)
Edit `lib/services/image_service.dart` and add your Unsplash API key.

### 4. Run the App

#### On Android
```bash
# Connect an Android device or start an emulator
flutter run
```

#### On iOS (macOS only)
```bash
# Connect an iOS device or start a simulator
flutter run
```

#### Build APK (Android)
```bash
flutter build apk --release
```

The APK will be in `build/app/outputs/flutter-apk/app-release.apk`

#### Build App Bundle (Android)
```bash
flutter build appbundle --release
```

#### Build iOS App (macOS only)
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   ├── word.dart                  # Word data model
│   └── learning_session.dart      # Session and progress models
├── services/
│   ├── word_repository.dart       # Vocabulary data
│   ├── tts_service.dart           # Text-to-speech
│   ├── speech_recognition_service.dart  # Speech recognition
│   ├── image_service.dart         # Image fetching
│   ├── learning_provider.dart     # State management
│   └── progress_service.dart      # Progress tracking
├── screens/
│   └── learning_screen.dart       # Main learning interface
└── widgets/                       # Reusable widgets (future)
```

## How to Use

### 1. Start Learning
- The app starts with Russian by default
- You'll see a word with its image, translation, and phonetics

### 2. Hear Pronunciation
- Tap the "Hear Pronunciation" button
- Listen carefully to the native pronunciation

### 3. Practice Speaking
- Tap "Practice Pronunciation"
- Speak the word clearly
- Get instant feedback on accuracy
- Auto-advances on correct pronunciation (75%+ match)

### 4. Adjust Settings
- Tap the settings icon (top right)
- Choose your target language (Russian/Cantonese/Spanish)
- Choose your native language (affects phonetic display)
- Select a category (Basic/Food/Travel/etc.)

### 5. Track Progress
- View stats at the top:
  - Correct answers
  - Total attempts
  - Current streak
  - Accuracy percentage

## Permissions

The app requires the following permissions:

### Android
- **INTERNET**: To fetch images from Unsplash
- **RECORD_AUDIO**: For speech recognition
- **BLUETOOTH**: For audio output (optional)

### iOS
- **Microphone**: For speech recognition
- Add to `ios/Runner/Info.plist`:
  ```xml
  <key>NSMicrophoneUsageDescription</key>
  <string>We need microphone access to practice pronunciation</string>
  <key>NSSpeechRecognitionUsageDescription</key>
  <string>We need speech recognition to check your pronunciation</string>
  ```

## Adding More Words

To add more vocabulary, edit `lib/services/word_repository.dart`:

```dart
Word(
  id: 'unique_id',
  text: 'word in target language',
  language: 'ru', // or 'zh-HK', 'es'
  englishTranslation: 'english meaning',
  category: 'Basic', // or 'Food', 'Travel', etc.
  romanization: 'romanized version',
  phoneticsByLanguage: {
    'en': 'phonetics for English speakers',
    'es': 'phonetics for Spanish speakers',
  },
  imageQuery: 'search query for images',
),
```

## Troubleshooting

### Speech Recognition Not Working
1. Check microphone permissions are granted
2. Ensure device has internet connection (required for speech recognition)
3. Try speaking more clearly and closer to the microphone
4. Check that the target language is supported on your device

### TTS Not Working
1. Ensure device volume is not muted
2. Check that TTS voices are downloaded for the target language
3. Go to device Settings > Accessibility > Text-to-Speech to install languages

### Images Not Loading
1. Check internet connection
2. Add your Unsplash API key in `image_service.dart`
3. If using free tier, you may hit API rate limits

### Build Errors
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

## Technology Stack

- **Flutter**: UI framework
- **Provider**: State management
- **flutter_tts**: Text-to-speech
- **speech_to_text**: Speech recognition
- **cached_network_image**: Image caching
- **shared_preferences**: Local storage
- **http**: API requests

## Future Enhancements

- [ ] AI-generated images (Stable Diffusion/DALL-E)
- [ ] Offline mode with pre-downloaded images
- [ ] More languages (Mandarin, Japanese, Korean, Arabic)
- [ ] Spaced repetition algorithm
- [ ] Sentence practice mode
- [ ] User accounts and cloud sync
- [ ] Custom vocabulary lists
- [ ] Gamification (levels, achievements)
- [ ] Social features (compete with friends)

## Contributing

Contributions welcome! To add a new language:

1. Add vocabulary data in `word_repository.dart`
2. Update language mappings in `tts_service.dart` and `speech_recognition_service.dart`
3. Add phonetic transcriptions for different native languages
4. Test thoroughly with native speakers

## License

MIT License - feel free to use, modify, and distribute!

## Credits

- Images powered by Unsplash API
- Speech recognition by Google/Apple
- Built with Flutter

## Support

For issues or questions:
1. Check the Troubleshooting section
2. Open an issue on GitHub
3. Consult Flutter documentation: https://flutter.dev/docs

---

**Happy Learning!**

Made with ❤️ for language learners worldwide.
