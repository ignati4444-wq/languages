import '../models/word.dart';

class WordRepository {
  // Sample vocabulary data from your HTML files
  static final Map<String, List<Word>> _wordsByLanguage = {
    'ru': _russianWords,
    'zh-HK': _cantoneseWords,
    'es': _spanishWords,
  };

  List<Word> getWordsByLanguage(String language, {String? category}) {
    final words = _wordsByLanguage[language] ?? [];
    if (category == null || category == 'All') {
      return words;
    }
    return words.where((w) => w.category == category).toList();
  }

  List<String> getCategories(String language) {
    final words = _wordsByLanguage[language] ?? [];
    final categories = words.map((w) => w.category).toSet().toList();
    categories.sort();
    return ['All', ...categories];
  }

  static final List<Word> _russianWords = [
    // Basic
    Word(
      id: 'ru_1',
      text: 'привет',
      language: 'ru',
      englishTranslation: 'hello',
      category: 'Basic',
      romanization: 'privet',
      phoneticsByLanguage: {
        'en': 'pree-VYET',
        'es': 'pri-VYET',
        'zh': 'pǔ-lǐ-wéi-tè'
      },
      imageQuery: 'hello greeting people waving',
    ),
    Word(
      id: 'ru_2',
      text: 'спасибо',
      language: 'ru',
      englishTranslation: 'thank you',
      category: 'Basic',
      romanization: 'spasibo',
      phoneticsByLanguage: {
        'en': 'spa-SEE-bah',
        'es': 'spa-SI-bo',
        'zh': 'sī-pà-xī-bō'
      },
      imageQuery: 'thank you gratitude',
    ),
    Word(
      id: 'ru_3',
      text: 'да',
      language: 'ru',
      englishTranslation: 'yes',
      category: 'Basic',
      romanization: 'da',
      phoneticsByLanguage: {
        'en': 'dah',
        'es': 'da',
        'zh': 'dá'
      },
      imageQuery: 'yes thumbs up approval',
    ),
    Word(
      id: 'ru_4',
      text: 'нет',
      language: 'ru',
      englishTranslation: 'no',
      category: 'Basic',
      romanization: 'nyet',
      phoneticsByLanguage: {
        'en': 'nyet',
        'es': 'nyet',
        'zh': 'niè-tè'
      },
      imageQuery: 'no stop hand',
    ),
    Word(
      id: 'ru_5',
      text: 'пожалуйста',
      language: 'ru',
      englishTranslation: 'please',
      category: 'Basic',
      romanization: 'pozhaluysta',
      phoneticsByLanguage: {
        'en': 'pah-ZHAH-loo-stah',
        'es': 'po-zha-LUIS-ta',
        'zh': 'pō-zhā-lǔ-sī-tǎ'
      },
      imageQuery: 'please polite request',
    ),
    // Food
    Word(
      id: 'ru_6',
      text: 'хлеб',
      language: 'ru',
      englishTranslation: 'bread',
      category: 'Food',
      romanization: 'khleb',
      phoneticsByLanguage: {
        'en': 'hlyeb',
        'es': 'jlyeb',
        'zh': 'hè-liè-bù'
      },
      imageQuery: 'fresh bread loaf',
    ),
    Word(
      id: 'ru_7',
      text: 'вода',
      language: 'ru',
      englishTranslation: 'water',
      category: 'Food',
      romanization: 'voda',
      phoneticsByLanguage: {
        'en': 'vah-DAH',
        'es': 'vo-DA',
        'zh': 'wō-dá'
      },
      imageQuery: 'water glass clear',
    ),
    Word(
      id: 'ru_8',
      text: 'кофе',
      language: 'ru',
      englishTranslation: 'coffee',
      category: 'Food',
      romanization: 'kofe',
      phoneticsByLanguage: {
        'en': 'KOH-feh',
        'es': 'KO-fe',
        'zh': 'kē-fěi'
      },
      imageQuery: 'coffee cup hot',
    ),
  ];

  static final List<Word> _cantoneseWords = [
    // Basic
    Word(
      id: 'zh_1',
      text: '你好',
      language: 'zh-HK',
      englishTranslation: 'hello',
      category: 'Basic',
      romanization: 'nei5 hou2',
      phoneticsByLanguage: {
        'en': 'nay hoh',
        'es': 'nei jó',
        'ru': 'нэй хоу'
      },
      imageQuery: 'hello greeting asian',
    ),
    Word(
      id: 'zh_2',
      text: '多謝',
      language: 'zh-HK',
      englishTranslation: 'thank you',
      category: 'Basic',
      romanization: 'do1 ze6',
      phoneticsByLanguage: {
        'en': 'daw jeh',
        'es': 'do tsé',
        'ru': 'до це'
      },
      imageQuery: 'thank you gratitude asian',
    ),
    Word(
      id: 'zh_3',
      text: '係',
      language: 'zh-HK',
      englishTranslation: 'yes',
      category: 'Basic',
      romanization: 'hai6',
      phoneticsByLanguage: {
        'en': 'high',
        'es': 'jái',
        'ru': 'хай'
      },
      imageQuery: 'yes approval',
    ),
    Word(
      id: 'zh_4',
      text: '唔係',
      language: 'zh-HK',
      englishTranslation: 'no',
      category: 'Basic',
      romanization: 'm4 hai6',
      phoneticsByLanguage: {
        'en': 'mm high',
        'es': 'mm jái',
        'ru': 'мм хай'
      },
      imageQuery: 'no disagreement',
    ),
    // Food
    Word(
      id: 'zh_5',
      text: '飯',
      language: 'zh-HK',
      englishTranslation: 'rice',
      category: 'Food',
      romanization: 'faan6',
      phoneticsByLanguage: {
        'en': 'fahn',
        'es': 'fán',
        'ru': 'фаан'
      },
      imageQuery: 'white rice bowl',
    ),
    Word(
      id: 'zh_6',
      text: '水',
      language: 'zh-HK',
      englishTranslation: 'water',
      category: 'Food',
      romanization: 'seoi2',
      phoneticsByLanguage: {
        'en': 'soy',
        'es': 'soí',
        'ru': 'сой'
      },
      imageQuery: 'water glass',
    ),
  ];

  static final List<Word> _spanishWords = [
    // Basic
    Word(
      id: 'es_1',
      text: 'hola',
      language: 'es',
      englishTranslation: 'hello',
      category: 'Basic',
      romanization: 'hola',
      phoneticsByLanguage: {
        'en': 'OH-lah',
        'zh': 'ò-lā',
        'ru': 'ола'
      },
      imageQuery: 'hello greeting spanish',
    ),
    Word(
      id: 'es_2',
      text: 'gracias',
      language: 'es',
      englishTranslation: 'thank you',
      category: 'Basic',
      romanization: 'gracias',
      phoneticsByLanguage: {
        'en': 'GRAH-see-ahs',
        'zh': 'gé-lā-xī-ā-sī',
        'ru': 'грасиас'
      },
      imageQuery: 'thank you gratitude',
    ),
    Word(
      id: 'es_3',
      text: 'sí',
      language: 'es',
      englishTranslation: 'yes',
      category: 'Basic',
      romanization: 'si',
      phoneticsByLanguage: {
        'en': 'see',
        'zh': 'xī',
        'ru': 'си'
      },
      imageQuery: 'yes approval',
    ),
    Word(
      id: 'es_4',
      text: 'no',
      language: 'es',
      englishTranslation: 'no',
      category: 'Basic',
      romanization: 'no',
      phoneticsByLanguage: {
        'en': 'noh',
        'zh': 'nō',
        'ru': 'но'
      },
      imageQuery: 'no stop',
    ),
    // Food
    Word(
      id: 'es_5',
      text: 'agua',
      language: 'es',
      englishTranslation: 'water',
      category: 'Food',
      romanization: 'agua',
      phoneticsByLanguage: {
        'en': 'AH-gwah',
        'zh': 'ā-guā',
        'ru': 'агуа'
      },
      imageQuery: 'water glass',
    ),
    Word(
      id: 'es_6',
      text: 'pan',
      language: 'es',
      englishTranslation: 'bread',
      category: 'Food',
      romanization: 'pan',
      phoneticsByLanguage: {
        'en': 'pahn',
        'zh': 'pān',
        'ru': 'пан'
      },
      imageQuery: 'bread fresh loaf',
    ),
  ];
}
