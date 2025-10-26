import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/learning_session.dart';

class ProgressService {
  static const String _progressKey = 'user_progress';

  Future<void> saveProgress(UserProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode(progress.toJson());
    await prefs.setString(_progressKey, json);
  }

  Future<UserProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_progressKey);

    if (jsonString != null) {
      final json = jsonDecode(jsonString);
      return UserProgress.fromJson(json);
    }

    // Return default progress if none exists
    return UserProgress(userId: 'default_user');
  }

  Future<void> updateProgress({
    required String language,
    required int wordsCompleted,
    required int totalAttempts,
    required int streak,
  }) async {
    final progress = await loadProgress();

    // Update words completed
    final updatedWordsCompleted = Map<String, int>.from(progress.wordsCompleted);
    updatedWordsCompleted[language] =
        (updatedWordsCompleted[language] ?? 0) + wordsCompleted;

    // Update total attempts
    final updatedTotalAttempts = Map<String, int>.from(progress.totalAttempts);
    updatedTotalAttempts[language] =
        (updatedTotalAttempts[language] ?? 0) + totalAttempts;

    // Update longest streak
    final newLongestStreak = streak > progress.longestStreak
        ? streak
        : progress.longestStreak;

    final updatedProgress = UserProgress(
      userId: progress.userId,
      wordsCompleted: updatedWordsCompleted,
      totalAttempts: updatedTotalAttempts,
      longestStreak: newLongestStreak,
      lastStudyDate: DateTime.now(),
    );

    await saveProgress(updatedProgress);
  }

  Future<Map<String, dynamic>> getStatistics() async {
    final progress = await loadProgress();

    int totalWords = 0;
    int totalAttempts = 0;

    progress.wordsCompleted.values.forEach((count) => totalWords += count);
    progress.totalAttempts.values.forEach((count) => totalAttempts += count);

    return {
      'totalWords': totalWords,
      'totalAttempts': totalAttempts,
      'longestStreak': progress.longestStreak,
      'lastStudyDate': progress.lastStudyDate,
      'byLanguage': progress.wordsCompleted,
    };
  }

  Future<void> clearProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_progressKey);
  }
}
