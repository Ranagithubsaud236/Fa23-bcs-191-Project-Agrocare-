// screens/detection_screen.dart
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../services/local_data.dart';
import '../services/language_service.dart';
import '../utils/constants.dart';

class DetectionScreen extends StatefulWidget {
  const DetectionScreen({super.key});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  File? _image;
  bool _isLoading = false;
  Map<String, dynamic>? _diseaseData;
  String? _selectedCrop;
  List<String> _selectedSymptoms = [];

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);

      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
          _diseaseData = null;
          _selectedSymptoms = [];
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${LanguageService.t('error')}: $e')),
        );
      }
    }
  }

  Future<void> _analyzeImage() async {
    if (_image == null || _selectedCrop == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Step 1: Get disease info from local database
      await Future.delayed(const Duration(seconds: 2)); // Simulate processing

      // Get disease based on selected crop and symptoms
      final diseaseInfo = LocalData.getDiseaseByCropAndSymptoms(
        _selectedCrop!,
        _selectedSymptoms,
      );

      setState(() {
        _diseaseData = diseaseInfo;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${LanguageService.t('error')}: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _showCropSelectionDialog() async {
    final selectedCrop = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(LanguageService.t('selectCrop')),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: AppConstants.cropTypes.length,
            itemBuilder: (context, index) {
              final crop = AppConstants.cropTypes[index];
              return ListTile(
                title: Text(crop),
                onTap: () => Navigator.pop(context, crop),
              );
            },
          ),
        ),
      ),
    );

    if (selectedCrop != null) {
      setState(() {
        _selectedCrop = selectedCrop;
      });
    }
  }

  Future<void> _showSymptomSelectionDialog() async {
    final selectedSymptoms = await showDialog<List<String>>(
      context: context,
      builder: (context) {
        List<String> tempSymptoms = List.from(_selectedSymptoms);

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(LanguageService.t('selectSymptoms')),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: AppConstants.commonSymptoms.length,
                  itemBuilder: (context, index) {
                    final symptom = AppConstants.commonSymptoms[index];
                    return CheckboxListTile(
                      title: Text(symptom),
                      value: tempSymptoms.contains(symptom),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            tempSymptoms.add(symptom);
                          } else {
                            tempSymptoms.remove(symptom);
                          }
                        });
                      },
                    );
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, []),
                  child: Text(LanguageService.t('cancel')),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, tempSymptoms),
                  child: Text(LanguageService.t('done')),
                ),
              ],
            );
          },
        );
      },
    );

    if (selectedSymptoms != null) {
      setState(() {
        _selectedSymptoms = selectedSymptoms;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LanguageService.t('detectDisease')),
        backgroundColor: AppConstants.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Upload Section
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      LanguageService.t('uploadImage'),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppConstants.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Image Preview or Placeholder
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: _image == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.photo_library,
                                  size: 60,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  LanguageService.t('noImageSelected'),
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                              ],
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                _image!,
                                fit: BoxFit.cover,
                                height: 200,
                                width: double.infinity,
                              ),
                            ),
                    ),

                    const SizedBox(height: 20),

                    // Camera/Gallery Buttons (use Expanded to avoid overflow)
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppConstants.primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                            ),
                            onPressed: () => _pickImage(ImageSource.camera),
                            icon: const Icon(Icons.camera_alt),
                            label: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(LanguageService.t('takePhoto')),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppConstants.secondaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                            ),
                            onPressed: () => _pickImage(ImageSource.gallery),
                            icon: const Icon(Icons.photo_library),
                            label: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                LanguageService.t('chooseFromGallery'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Clear Button
                    if (_image != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: TextButton.icon(
                          onPressed: () {
                            setState(() {
                              _image = null;
                              _diseaseData = null;
                              _selectedCrop = null;
                              _selectedSymptoms = [];
                            });
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
                          label: Text(
                            LanguageService.t('clearImage'),
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Crop Selection
            if (_image != null && _selectedCrop == null) ...[
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const ListTile(
                        leading: Icon(Icons.grass, color: Colors.green),
                        title: Text(
                          'Step 1: Select Crop Type',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Choose the crop from the list below'),
                      ),
                      ElevatedButton(
                        onPressed: _showCropSelectionDialog,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppConstants.primaryColor,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: Text(LanguageService.t('selectCrop')),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],

            // Symptom Selection
            if (_image != null && _selectedCrop != null) ...[
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.medical_services,
                          color: Colors.orange,
                        ),
                        title: Text(
                          LanguageService.t('selectSymptoms'),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          _selectedSymptoms.isEmpty
                              ? LanguageService.t('noImageSelected')
                              : 'Selected: ${_selectedSymptoms.join(', ')}',
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _showSymptomSelectionDialog,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),
                              child: Text(LanguageService.t('selectSymptoms')),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _selectedSymptoms.isNotEmpty
                                  ? _analyzeImage
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppConstants.primaryColor,
                                foregroundColor: Colors.white,
                              ),
                              child: Text(LanguageService.t('analyze')),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],

            // Loading Indicator
            if (_isLoading) ...[
              const SizedBox(height: 30),
              Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    const SizedBox(height: 10),
                    Text(LanguageService.t('analyzing')),
                  ],
                ),
              ),
            ],

            // Disease Results
            if (_diseaseData != null && !_isLoading) ...[
              const SizedBox(height: 20),
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.warning, color: Colors.red),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _diseaseData!['disease_name'] ??
                                    'Unknown Disease',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildInfoRow(
                        'Affected Crop:',
                        _diseaseData!['crop'] ?? 'N/A',
                      ),
                      _buildInfoRow(
                        'Symptoms:',
                        _diseaseData!['symptoms'] ?? 'No symptoms data',
                      ),
                      _buildInfoRow(
                        'Cause:',
                        _diseaseData!['cause'] ?? 'Unknown cause',
                      ),
                      const SizedBox(height: 10),
                      _buildInfoRow(
                        'Scientific Name:',
                        _diseaseData!['scientific_name'] ?? 'N/A',
                      ),
                      _buildInfoRow(
                        'Spread Conditions:',
                        _diseaseData!['spread_conditions'] ?? 'N/A',
                      ),
                      _buildInfoRow(
                        'Season:',
                        _diseaseData!['season'] ?? 'N/A',
                      ),
                      const Divider(height: 30),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Recommended Treatment:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppConstants.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              _diseaseData!['treatment'] ??
                                  'No treatment available',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (_diseaseData!['chemical_pesticide'] != null)
                        _buildInfoRow(
                          'Chemical Pesticide:',
                          _diseaseData!['chemical_pesticide'],
                        ),
                      if (_diseaseData!['organic_solution'] != null)
                        _buildInfoRow(
                          'Organic Solution:',
                          _diseaseData!['organic_solution'],
                        ),
                      if (_diseaseData!['dosage'] != null)
                        _buildInfoRow('Dosage:', _diseaseData!['dosage']),
                      if (_diseaseData!['prevention'] != null)
                        _buildInfoRow(
                          'Prevention Tips:',
                          _diseaseData!['prevention'],
                        ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Navigate to expert screen
                            Navigator.pushNamed(context, '/expert');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          icon: const Icon(Icons.contact_support),
                          label: Text(LanguageService.t('contactExpert')),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(value ?? 'N/A', style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
