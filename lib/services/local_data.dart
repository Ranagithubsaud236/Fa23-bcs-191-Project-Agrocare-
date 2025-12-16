// services/local_data.dart
class LocalData {
  // Local disease database - You can expand this with more data
  static final Map<String, dynamic> diseaseDatabase = {
    'wheat': {
      'rust': {
        'disease_name': 'Wheat Rust',
        'scientific_name': 'Puccinia striiformis',
        'crop': 'Wheat',
        'symptoms':
            'Orange to yellow pustules on leaves and stems, reduced grain size',
        'cause': 'Fungal infection spread by wind',
        'prevention': 'Use resistant varieties, timely sowing, proper spacing',
        'treatment': 'Apply fungicides like Tebuconazole or Propiconazole',
        'chemical_pesticide': 'Tilt 250 EC (2ml per liter of water)',
        'organic_solution': 'Neem oil spray (5ml per liter)',
        'dosage': '250-300 ml per acre',
        'spread_conditions': 'Cool temperatures (15-20°C) with high humidity',
        'season': 'Rabi season (Nov-Feb)',
      },
      'blight': {
        'disease_name': 'Wheat Blight',
        'scientific_name': 'Xanthomonas campestris',
        'crop': 'Wheat',
        'symptoms': 'Brown spots with yellow halos on leaves, leaf blight',
        'cause': 'Bacterial infection through wounds or natural openings',
        'prevention':
            'Crop rotation, seed treatment, avoid overhead irrigation',
        'treatment': 'Copper-based bactericides',
        'chemical_pesticide': 'Copper Oxychloride 50% WP (3g per liter)',
        'organic_solution': 'Garlic extract spray',
        'dosage': '2-3 kg per acre',
        'spread_conditions': 'Warm, humid conditions',
        'season': 'Throughout growing season',
      },
      'smut': {
        'disease_name': 'Wheat Smut',
        'scientific_name': 'Ustilago tritici',
        'crop': 'Wheat',
        'symptoms': 'Black powdery mass replacing grains',
        'cause': 'Seed-borne fungal disease',
        'prevention': 'Use certified disease-free seeds',
        'treatment': 'Seed treatment with fungicides',
        'chemical_pesticide': 'Carboxin 37.5% + Thiram 37.5% DS',
        'organic_solution': 'Hot water treatment of seeds',
        'dosage': '2.5g per kg of seed',
        'spread_conditions': 'Cool, moist conditions during flowering',
        'season': 'Flowering stage',
      },
    },
    'rice': {
      'blast': {
        'disease_name': 'Rice Blast',
        'scientific_name': 'Pyricularia oryzae',
        'crop': 'Rice',
        'symptoms': 'Diamond-shaped lesions with gray centers, neck blast',
        'cause': 'Fungal pathogen favored by high nitrogen',
        'prevention': 'Balanced fertilization, proper water management',
        'treatment': 'Systemic fungicides',
        'chemical_pesticide': 'Tricyclazole 75% WP (0.6g per liter)',
        'organic_solution': 'Pseudomonas fluorescens culture',
        'dosage': '250-300g per acre',
        'spread_conditions': 'High humidity, temperature 25-28°C',
        'season': 'Kharif season',
      },
      'bacterial_leaf_blight': {
        'disease_name': 'Bacterial Leaf Blight',
        'scientific_name': 'Xanthomonas oryzae',
        'crop': 'Rice',
        'symptoms': 'Yellow stripes on leaves, wilting, drying',
        'cause': 'Bacterial infection through wounds',
        'prevention': 'Avoid wounding plants, proper drainage',
        'treatment': 'Streptomycin or Copper compounds',
        'chemical_pesticide': 'Streptocycline (500 ppm)',
        'organic_solution': 'Neem seed kernel extract',
        'dosage': '100g per acre',
        'spread_conditions': 'High temperature and humidity',
        'season': 'Tillering to flowering stage',
      },
      'sheath_blight': {
        'disease_name': 'Sheath Blight',
        'scientific_name': 'Rhizoctonia solani',
        'crop': 'Rice',
        'symptoms': 'Elliptical lesions on leaf sheaths',
        'cause': 'Soil-borne fungus',
        'prevention': 'Proper spacing, avoid excess nitrogen',
        'treatment': 'Contact fungicides',
        'chemical_pesticide': 'Validamycin 3% L (2ml per liter)',
        'organic_solution': 'Trichoderma viride application',
        'dosage': '1 liter per acre',
        'spread_conditions': 'High plant density, high humidity',
        'season': 'Tillering stage',
      },
    },
    'cotton': {
      'leaf_curl_virus': {
        'disease_name': 'Cotton Leaf Curl Virus',
        'scientific_name': 'Begomovirus',
        'crop': 'Cotton',
        'symptoms': 'Leaf curling, vein thickening, stunted growth',
        'cause': 'Virus transmitted by whitefly',
        'prevention': 'Whitefly control, resistant varieties',
        'treatment': 'No direct treatment, manage symptoms',
        'chemical_pesticide': 'Imidacloprid for whitefly control',
        'organic_solution': 'Yellow sticky traps',
        'dosage': '20-40 ml per acre',
        'spread_conditions': 'Dry weather favors whitefly population',
        'season': 'Early growth stage',
      },
      'boll_rot': {
        'disease_name': 'Boll Rot',
        'scientific_name': 'Various fungi/bacteria',
        'crop': 'Cotton',
        'symptoms': 'Discolored bolls, rotting, premature opening',
        'cause': 'Fungal or bacterial infection',
        'prevention': 'Proper spacing, avoid excess irrigation',
        'treatment': 'Fungicide application',
        'chemical_pesticide': 'Carbendazim 50% WP (1g per liter)',
        'organic_solution': 'Proper drainage, aeration',
        'dosage': '500g per acre',
        'spread_conditions': 'High humidity during boll formation',
        'season': 'Boll development stage',
      },
    },
    'sugarcane': {
      'red_rot': {
        'disease_name': 'Red Rot',
        'scientific_name': 'Colletotrichum falcatum',
        'crop': 'Sugarcane',
        'symptoms': 'Reddish internal tissue, sour smell',
        'cause': 'Fungal infection through wounds',
        'prevention': 'Use disease-free setts, crop rotation',
        'treatment': 'Hot water treatment of setts',
        'chemical_pesticide': 'Carbendazim for sett treatment',
        'organic_solution': 'Trichoderma treatment of setts',
        'dosage': '2g per liter for sett treatment',
        'spread_conditions': 'High temperature and rainfall',
        'season': 'Throughout crop cycle',
      },
    },
    'vegetables': {
      'early_blight': {
        'disease_name': 'Early Blight',
        'scientific_name': 'Alternaria solani',
        'crop': 'Tomato, Potato, Brinjal',
        'symptoms': 'Concentric rings on leaves, defoliation',
        'cause': 'Fungal spores in soil or plant debris',
        'prevention': 'Crop rotation, proper spacing',
        'treatment': 'Protective fungicides',
        'chemical_pesticide': 'Chlorothalonil 75% WP (2g per liter)',
        'organic_solution': 'Copper hydroxide spray',
        'dosage': '500-750g per acre',
        'spread_conditions': 'Warm, humid weather',
        'season': 'Throughout growing season',
      },
      'powdery_mildew': {
        'disease_name': 'Powdery Mildew',
        'scientific_name': 'Erysiphe spp.',
        'crop': 'Cucurbits, Peas, Okra',
        'symptoms': 'White powdery growth on leaves',
        'cause': 'Fungal spores spread by wind',
        'prevention': 'Good air circulation, resistant varieties',
        'treatment': 'Sulfur-based fungicides',
        'chemical_pesticide': 'Wettable Sulfur 80% WP (3g per liter)',
        'organic_solution': 'Milk spray (1:9 ratio with water)',
        'dosage': '2-3 kg per acre',
        'spread_conditions': 'Dry weather with high humidity at night',
        'season': 'Dry seasons',
      },
    },
  };

  // Get disease by crop and symptom matching
  static Map<String, dynamic>? getDiseaseByCropAndSymptoms(
    String crop,
    List<String> symptoms,
  ) {
    if (!diseaseDatabase.containsKey(crop.toLowerCase())) {
      return null;
    }

    final cropDiseases = diseaseDatabase[crop.toLowerCase()];

    // Simple symptom matching algorithm
    for (final disease in cropDiseases.values) {
      final diseaseSymptoms = disease['symptoms'] as String;
      int matchCount = 0;

      for (final symptom in symptoms) {
        if (diseaseSymptoms.toLowerCase().contains(symptom.toLowerCase())) {
          matchCount++;
        }
      }

      // If at least one symptom matches, return this disease
      if (matchCount > 0) {
        return disease;
      }
    }

    // Return first disease if no symptom matches
    return cropDiseases.values.first;
  }

  // Get all diseases for a crop
  static List<Map<String, dynamic>> getDiseasesForCrop(String crop) {
    if (!diseaseDatabase.containsKey(crop.toLowerCase())) {
      return [];
    }

    final cropDiseases = diseaseDatabase[crop.toLowerCase()];
    return List<Map<String, dynamic>>.from(cropDiseases.values);
  }

  // Get all crops in database
  static List<String> getAvailableCrops() {
    return diseaseDatabase.keys.toList();
  }

  // Get pesticide shops near location (mock data)
  static List<Map<String, dynamic>> getNearbyPesticideShops(
    double lat,
    double long,
    double radiusKm,
  ) {
    // Mock data - in real app, this would come from API
    return [
      {
        'name': 'Green Agro Chemicals',
        'address': 'Main Bazaar, Lahore',
        'distance': '1.2 km',
        'phone': '+92 42 1234567',
        'rating': 4.5,
        'open': true,
      },
      {
        'name': 'Farmers Fertilizer Store',
        'address': 'Faisalabad Road, Lahore',
        'distance': '2.5 km',
        'phone': '+92 42 2345678',
        'rating': 4.2,
        'open': true,
      },
      {
        'name': 'Agri Solutions Center',
        'address': 'Multan Road, Lahore',
        'distance': '3.8 km',
        'phone': '+92 42 3456789',
        'rating': 4.0,
        'open': false,
      },
    ];
  }

  // Get treatment recommendations
  static Map<String, dynamic> getTreatmentRecommendations(String diseaseName) {
    // Mock recommendations based on disease
    return {
      'immediate_actions': [
        'Remove and destroy infected plant parts',
        'Avoid overhead watering',
        'Improve air circulation',
      ],
      'chemical_treatment': 'Apply recommended fungicide',
      'organic_alternatives': [
        'Neem oil spray',
        'Garlic extract',
        'Baking soda solution',
      ],
      'prevention_tips': [
        'Practice crop rotation',
        'Use resistant varieties',
        'Maintain proper plant spacing',
        'Avoid excess nitrogen fertilizer',
      ],
    };
  }
}
