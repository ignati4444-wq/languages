import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/learning_provider.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LearningProvider>().startSession();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Language Learning'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showSettings(context),
          ),
        ],
      ),
      body: Consumer<LearningProvider>(
        builder: (context, provider, child) {
          final word = provider.currentWord;
          final session = provider.session;

          if (word == null || session == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Progress bar
                _buildProgressBar(session),

                // Stats
                _buildStats(session),

                const SizedBox(height: 20),

                // Image
                _buildImage(provider),

                const SizedBox(height: 20),

                // Word card
                _buildWordCard(word, provider),

                const SizedBox(height: 20),

                // Feedback
                if (provider.showFeedback) _buildFeedback(provider),

                const SizedBox(height: 20),

                // Controls
                _buildControls(provider),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressBar(session) {
    return LinearProgressIndicator(
      value: session.totalAttempts > 0 ? session.accuracy / 100 : 0,
      minHeight: 8,
      backgroundColor: Colors.grey[300],
      valueColor: AlwaysStoppedAnimation<Color>(
        session.accuracy >= 80 ? Colors.green : Colors.orange,
      ),
    );
  }

  Widget _buildStats(session) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[100],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Correct', '${session.correctAnswers}', Colors.green),
          _buildStatItem('Total', '${session.totalAttempts}', Colors.blue),
          _buildStatItem('Streak', '${session.streak}', Colors.orange),
          _buildStatItem('Accuracy', '${session.accuracy.toStringAsFixed(0)}%',
              Colors.purple),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildImage(LearningProvider provider) {
    return Container(
      height: 200,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[300],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : provider.currentImageUrl != null
                ? CachedNetworkImage(
                    imageUrl: provider.currentImageUrl!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.image, size: 50),
                  )
                : const Icon(Icons.image, size: 50),
      ),
    );
  }

  Widget _buildWordCard(word, LearningProvider provider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Word in target language
          Text(
            word.text,
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 12),

          // Phonetics based on native language
          if (provider.getPhonetics().isNotEmpty)
            Text(
              provider.getPhonetics(),
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),

          const SizedBox(height: 12),

          // English translation
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              word.englishTranslation,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Category tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green[200]!),
            ),
            child: Text(
              word.category,
              style: TextStyle(
                fontSize: 12,
                color: Colors.green[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedback(LearningProvider provider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: provider.feedbackMessage.startsWith('✓')
            ? Colors.green[50]
            : Colors.orange[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: provider.feedbackMessage.startsWith('✓')
              ? Colors.green
              : Colors.orange,
          width: 2,
        ),
      ),
      child: Text(
        provider.feedbackMessage,
        style: TextStyle(
          fontSize: 16,
          color: provider.feedbackMessage.startsWith('✓')
              ? Colors.green[900]
              : Colors.orange[900],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildControls(LearningProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Speak button
          ElevatedButton.icon(
            onPressed: provider.speakCurrentWord,
            icon: const Icon(Icons.volume_up, size: 32),
            label: const Text('Hear Pronunciation', style: TextStyle(fontSize: 18)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 60),
            ),
          ),

          const SizedBox(height: 12),

          // Listen button
          ElevatedButton.icon(
            onPressed: provider.isListening
                ? provider.stopListening
                : provider.startListening,
            icon: Icon(
              provider.isListening ? Icons.mic : Icons.mic_none,
              size: 32,
            ),
            label: Text(
              provider.isListening ? 'Listening...' : 'Practice Pronunciation',
              style: const TextStyle(fontSize: 18),
            ),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              backgroundColor:
                  provider.isListening ? Colors.red : Colors.green,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 60),
            ),
          ),

          const SizedBox(height: 12),

          // Skip button
          OutlinedButton.icon(
            onPressed: provider.skipWord,
            icon: const Icon(Icons.skip_next),
            label: const Text('Skip Word', style: TextStyle(fontSize: 16)),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              minimumSize: const Size(double.infinity, 50),
            ),
          ),
        ],
      ),
    );
  }

  void _showSettings(BuildContext context) {
    final provider = context.read<LearningProvider>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: provider.targetLanguage,
              decoration: const InputDecoration(labelText: 'Target Language'),
              items: const [
                DropdownMenuItem(value: 'ru', child: Text('Russian')),
                DropdownMenuItem(value: 'zh-HK', child: Text('Cantonese')),
                DropdownMenuItem(value: 'es', child: Text('Spanish')),
              ],
              onChanged: (value) {
                if (value != null) {
                  provider.setLanguages(value, provider.nativeLanguage);
                }
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: provider.nativeLanguage,
              decoration: const InputDecoration(labelText: 'Native Language'),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'es', child: Text('Spanish')),
                DropdownMenuItem(value: 'zh', child: Text('Chinese')),
                DropdownMenuItem(value: 'ru', child: Text('Russian')),
              ],
              onChanged: (value) {
                if (value != null) {
                  provider.setLanguages(provider.targetLanguage, value);
                }
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: provider.selectedCategory,
              decoration: const InputDecoration(labelText: 'Category'),
              items: provider.availableCategories
                  .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  provider.setCategory(value);
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
