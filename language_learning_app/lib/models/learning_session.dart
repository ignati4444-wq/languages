class LearningSession {
  final String targetLanguage;
  final String nativeLanguage;
  final String category;
  int currentIndex;
  int correctAnswers;
  int totalAttempts;
  int streak;
  DateTime startTime;

  LearningSession({
    required this.targetLanguage,
    required this.nativeLanguage,
    required this.category,
    this.currentIndex = 0,
    this.correctAnswers = 0,
    this.totalAttempts = 0,
    this.streak = 0,
    DateTime? startTime,
  }) : startTime = startTime ?? DateTime.now();

  double get accuracy => totalAttempts > 0 ? (correctAnswers / totalAttempts) * 100 : 0;

  void recordCorrect() {
    correctAnswers++;
    totalAttempts++;
    streak++;
  }

  void recordIncorrect() {
    totalAttempts++;
    streak = 0;
  }

  void nextWord() {
    currentIndex++;
  }
}

class UserProgress {
  final String userId;
  final Map<String, int> wordsCompleted; // language -> count
  final Map<String, int> totalAttempts; // language -> count
  final int longestStreak;
  final DateTime lastStudyDate;

  UserProgress({
    required this.userId,
    this.wordsCompleted = const {},
    this.totalAttempts = const {},
    this.longestStreak = 0,
    DateTime? lastStudyDate,
  }) : lastStudyDate = lastStudyDate ?? DateTime.now();

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      userId: json['userId'] as String,
      wordsCompleted: Map<String, int>.from(json['wordsCompleted'] ?? {}),
      totalAttempts: Map<String, int>.from(json['totalAttempts'] ?? {}),
      longestStreak: json['longestStreak'] as int? ?? 0,
      lastStudyDate: json['lastStudyDate'] != null
          ? DateTime.parse(json['lastStudyDate'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'wordsCompleted': wordsCompleted,
      'totalAttempts': totalAttempts,
      'longestStreak': longestStreak,
      'lastStudyDate': lastStudyDate.toIso8601String(),
    };
  }
}
