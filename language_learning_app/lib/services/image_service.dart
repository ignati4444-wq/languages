import 'dart:convert';
import 'package:http/http.dart' as http;

class ImageService {
  // For production, use your own Unsplash API key
  // Get one free at: https://unsplash.com/developers
  static const String _unsplashAccessKey = 'YOUR_UNSPLASH_ACCESS_KEY';
  static const String _baseUrl = 'https://api.unsplash.com';

  // Cache to avoid repeated API calls
  final Map<String, String> _imageCache = {};

  /// Fetch image URL for a given query
  /// Returns URL or null if not found
  Future<String?> getImageUrl(String query) async {
    // Check cache first
    if (_imageCache.containsKey(query)) {
      return _imageCache[query];
    }

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/search/photos?query=$query&per_page=1&orientation=landscape'),
        headers: {
          'Authorization': 'Client-ID $_unsplashAccessKey',
        },
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'] != null && (data['results'] as List).isNotEmpty) {
          final imageUrl = data['results'][0]['urls']['regular'] as String;
          _imageCache[query] = imageUrl;
          return imageUrl;
        }
      }
    } catch (e) {
      print('Error fetching image: $e');
    }

    // Fallback: return a placeholder image
    return _getFallbackImage(query);
  }

  String _getFallbackImage(String query) {
    // Use a placeholder service or default image
    return 'https://via.placeholder.com/600x400/4A90E2/FFFFFF?text=${Uri.encodeComponent(query)}';
  }

  /// Alternative: Use Pexels API (also free)
  /// Uncomment this if you prefer Pexels over Unsplash
  /*
  static const String _pexelsApiKey = 'YOUR_PEXELS_API_KEY';

  Future<String?> getImageUrlFromPexels(String query) async {
    try {
      final response = await http.get(
        Uri.parse('https://api.pexels.com/v1/search?query=$query&per_page=1'),
        headers: {
          'Authorization': _pexelsApiKey,
        },
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['photos'] != null && (data['photos'] as List).isNotEmpty) {
          return data['photos'][0]['src']['large'] as String;
        }
      }
    } catch (e) {
      print('Error fetching image from Pexels: $e');
    }
    return null;
  }
  */

  void clearCache() {
    _imageCache.clear();
  }
}
