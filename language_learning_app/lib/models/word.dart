class Word {
  final String id;
  final String text;
  final String language; // 'ru', 'zh-HK', 'es'
  final String englishTranslation;
  final String category;
  final String? romanization; // For Cantonese (Jyutping), Russian (transliteration)
  final Map<String, String> phoneticsByLanguage; // Phonetics adapted to learner's native language
  final String? imageQuery; // Query for image search
  final String? imageUrl; // Cached image URL

  Word({
    required this.id,
    required this.text,
    required this.language,
    required this.englishTranslation,
    required this.category,
    this.romanization,
    this.phoneticsByLanguage = const {},
    this.imageQuery,
    this.imageUrl,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      id: json['id'] as String,
      text: json['text'] as String,
      language: json['language'] as String,
      englishTranslation: json['englishTranslation'] as String,
      category: json['category'] as String,
      romanization: json['romanization'] as String?,
      phoneticsByLanguage: Map<String, String>.from(json['phoneticsByLanguage'] ?? {}),
      imageQuery: json['imageQuery'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'language': language,
      'englishTranslation': englishTranslation,
      'category': category,
      'romanization': romanization,
      'phoneticsByLanguage': phoneticsByLanguage,
      'imageQuery': imageQuery,
      'imageUrl': imageUrl,
    };
  }

  String getPhonetics(String nativeLanguage) {
    return phoneticsByLanguage[nativeLanguage] ?? romanization ?? '';
  }
}
