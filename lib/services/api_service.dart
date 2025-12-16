import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  // Use YOUR NewsAPI key directly (no .env dependency)
  static const String _newsApiKey = '5249bdd6f2184bc0bea3da412dbd8e06';

  // ---------------- GET CROP-RELATED NEWS ----------------
  static Future<List<Map<String, dynamic>>> getCropNews() async {
    print(' STARTING NEWS FETCH FROM NEWSAPI');
    print(' Using API Key: ${_newsApiKey.substring(0, 8)}...');

    // Strategy 1: Try agriculture-specific search
    print('\n STRATEGY 1: Agriculture-specific search');
    var articles = await _fetchWithQuery(
      'https://newsapi.org/v2/everything?'
      'q=agriculture+farming+crops&'
      'language=en&'
      'pageSize=20&'
      'apiKey=$_newsApiKey',
    );

    if (articles.isNotEmpty) {
      print(' SUCCESS with Strategy 1: ${articles.length} articles');
      return articles;
    }

    // Strategy 2: Try broader search with agriculture keywords
    print('\n STRATEGY 2: Broader search');
    articles = await _fetchWithQuery(
      'https://newsapi.org/v2/everything?'
      'q=(agriculture OR farming OR crop OR farmer OR harvest OR wheat OR rice)&'
      'language=en&'
      'pageSize=20&'
      'apiKey=$_newsApiKey',
    );

    if (articles.isNotEmpty) {
      print('SUCCESS with Strategy 2: ${articles.length} articles');
      return articles;
    }

    // Strategy 3: Get general news (LAST RESORT - but REAL NEWS)
    print('\nSTRATEGY 3: General news as fallback');
    articles = await _fetchWithQuery(
      'https://newsapi.org/v2/top-headlines?'
      'country=us&'
      'category=general&'
      'pageSize=15&'
      'apiKey=$_newsApiKey',
    );

    if (articles.isNotEmpty) {
      print('SUCCESS with Strategy 3: ${articles.length} articles');
      // Filter for any agriculture-related content
      final filtered = articles.where((article) {
        final title = (article['title'] ?? '').toString().toLowerCase();
        return title.contains('agriculture') ||
            title.contains('farming') ||
            title.contains('crop') ||
            title.contains('farm') ||
            title.contains('food');
      }).toList();

      return filtered.isNotEmpty ? filtered : articles.take(5).toList();
    }

    // Strategy 4: Try different country
    print('\nSTRATEGY 4: Different country');
    articles = await _fetchWithQuery(
      'https://newsapi.org/v2/top-headlines?'
      'country=in&' // India has lots of agriculture news
      'category=general&'
      'pageSize=10&'
      'apiKey=$_newsApiKey',
    );

    if (articles.isNotEmpty) {
      print('SUCCESS with Strategy 4: ${articles.length} articles');
      return articles;
    }

    // Strategy 5: Business news (often contains agriculture)
    print('\nSTRATEGY 5: Business category');
    articles = await _fetchWithQuery(
      'https://newsapi.org/v2/top-headlines?'
      'country=us&'
      'category=business&'
      'pageSize=10&'
      'apiKey=$_newsApiKey',
    );

    if (articles.isNotEmpty) {
      print('SUCCESS with Strategy 5: ${articles.length} articles');
      return articles;
    }

    print('\nALL STRATEGIES FAILED - API KEY MIGHT BE INVALID');
    print('   Your key: ${_newsApiKey.substring(0, 8)}...');
    print('   Get a new key from: https://newsapi.org/register');

    // Return empty list - UI will show error
    return [];
  }

  // Helper method to fetch with a query
  static Future<List<Map<String, dynamic>>> _fetchWithQuery(
    String urlString,
  ) async {
    try {
      print('   Request: ${urlString.replaceAll(_newsApiKey, "HIDDEN")}');

      final response = await http.get(
        Uri.parse(urlString),
        headers: {'User-Agent': 'AgroCare/1.0', 'Accept': 'application/json'},
      );

      print('    Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final articles = List<Map<String, dynamic>>.from(
          data['articles'] ?? [],
        );

        if (articles.isNotEmpty) {
          print('   Got ${articles.length} articles');

          // Show first 3 titles
          for (
            int i = 0;
            i < (articles.length < 3 ? articles.length : 3);
            i++
          ) {
            final title = articles[i]['title']?.toString() ?? 'No Title';
            print('     ${i + 1}. "$title"');
          }

          return articles;
        }
      } else if (response.statusCode == 401) {
        print('  ERROR 401: Invalid API key');
      } else if (response.statusCode == 429) {
        print('   Rate limited');
      }
    } catch (e) {
      print(' Network error: $e');
    }

    return [];
  }

  // ============ DISEASE DETECTION METHODS (UNCHANGED) ============

  // ---------------- PLANTNET (DISEASES API) ----------------
  static String get _plantnetDiseasesUrl =>
      'https://my-api.plantnet.org/v2/diseases/identify';

  // ---------------- LOCAL DISEASE DATABASE ----------------
  static final Map<String, dynamic> _diseaseDatabase = {
    'wheat': {
      'rust': {
        'disease_name': 'Wheat Rust',
        'crop': 'Wheat',
        'symptoms': 'Orange/yellow pustules on leaves and stems',
        'cause': 'Fungal infection',
        'treatment':
            'Use fungicides like Tebuconazole. Remove infected plants.',
        'pesticide': 'Tilt 250 EC (2ml per liter)',
      },
      'blight': {
        'disease_name': 'Wheat Blight',
        'crop': 'Wheat',
        'symptoms': 'Brown spots with yellow halos on leaves',
        'cause': 'Bacterial infection',
        'treatment': 'Use copper-based fungicides. Practice crop rotation.',
        'pesticide': 'Copper Oxychloride (3g per liter)',
      },
    },
    'rice': {
      'blast': {
        'disease_name': 'Rice Blight',
        'crop': 'Rice',
        'symptoms': 'Diamond-shaped lesions with gray centers',
        'cause': 'Fungal pathogen Pyricularia oryzae',
        'treatment': 'Use resistant varieties. Apply Tricyclazole fungicide.',
        'pesticide': 'Tricyclazole 75% WP',
      },
    },
    'cotton': {
      'leaf_curl': {
        'disease_name': 'Cotton Leaf Curl Virus',
        'crop': 'Cotton',
        'symptoms': 'Leaf curling, stunted growth',
        'cause': 'Virus transmitted by whiteflies',
        'treatment': 'Use resistant varieties, control whiteflies',
        'pesticide': 'Imidacloprid for whitefly control',
      },
    },
    'sugarcane': {
      'red_rot': {
        'disease_name': 'Sugarcane Red Rot',
        'crop': 'Sugarcane',
        'symptoms': 'Reddish discoloration of stalks',
        'cause': 'Fungal infection',
        'treatment': 'Use disease-free setts, crop rotation',
        'pesticide': 'Carbendazim for sett treatment',
      },
    },
    'maize': {
      'leaf_blight': {
        'disease_name': 'Maize Leaf Blight',
        'crop': 'Maize',
        'symptoms': 'Long, elliptical lesions on leaves',
        'cause': 'Fungal infection',
        'treatment': 'Use resistant varieties, fungicide application',
        'pesticide': 'Mancozeb 75% WP',
      },
    },
  };

  // ---------------- DISEASE IDENTIFICATION ----------------
  static Future<Map<String, dynamic>> identifyDisease(File image) async {
    try {
      const plantnetApiKey = '2b10stotvwhswgJ7tbSUVGIO'; // Your PlantNet key
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(_plantnetDiseasesUrl),
      );
      request.fields['api-key'] = plantnetApiKey;
      request.fields['organs'] = 'leaf';

      request.files.add(
        await http.MultipartFile.fromPath('images', image.path),
      );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var jsonData = json.decode(responseData);

      if (jsonData['results'] != null && jsonData['results'].isNotEmpty) {
        var topResult = jsonData['results'][0];
        return {
          'identified': true,
          'disease_name': topResult['label'] ?? 'Unknown Disease',
          'confidence': topResult['score'],
          'eppo_code': topResult['name'],
        };
      } else {
        return {'identified': false, 'error': 'No disease recognized'};
      }
    } catch (e) {
      return {'identified': false, 'error': 'API request failed: $e'};
    }
  }

  // ---------------- CROP IDENTIFICATION ----------------
  static Future<String> identifyCrop(File image) async {
    final result = await identifyDisease(image);
    return (result['eppo_code'] ?? result['disease_name'] ?? 'unknown')
        .toString();
  }

  // ---------------- GET DISEASE INFO FROM LOCAL DB ----------------
  static Future<Map<String, dynamic>> getDiseaseInfo(
    String crop,
    List<String> symptoms,
  ) async {
    final cropLower = crop.toLowerCase();
    if (_diseaseDatabase.containsKey(cropLower)) {
      final diseases = _diseaseDatabase[cropLower];
      // Simple symptom matching (for FYP demonstration)
      for (var disease in diseases.values) {
        final diseaseSymptoms = (disease['symptoms'] as String).toLowerCase();
        if (symptoms.any(
          (symptom) => diseaseSymptoms.contains(symptom.toLowerCase()),
        )) {
          return disease;
        }
      }
      return diseases.values.first;
    }
    return {
      'disease_name': 'General Plant Disease',
      'crop': crop,
      'symptoms': 'Multiple symptoms detected',
      'cause': 'Pathogen infection',
      'treatment': 'Consult local agriculture officer',
      'pesticide': 'General fungicide recommended',
    };
  }
}
