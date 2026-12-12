import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/services/api_service.dart';
import '../../../../shared/widgets/glass_container.dart';
import 'ai_chat_section.dart';

class SubmitCaseHelper {
  static Map<String, dynamic> mapAiResponse(
    Map<String, dynamic> aiAnalysis, {
    required String fever,
    required String appetite,
    required String lesions,
    required bool usedImage,
  }) {
    return {
      'diseaseName': aiAnalysis['disease'] ?? 'Pending Review',
      'confidence': aiAnalysis['confidence'] ?? 0,
      'category': usedImage ? 'AI image based disease screening' : 'Symptom-based AI screening',
      'severity': aiAnalysis['severity'] ?? (fever == 'High' ? 'High' : 'Medium'),
      'symptoms': [
        {'label': 'Fever', 'value': fever},
        {'label': 'Appetite', 'value': appetite},
        {'label': 'Lesions', 'value': lesions},
      ],
      'keyDiagnosis': [
        aiAnalysis['analysis'] ?? 'Initial AI screening completed.',
        'A veterinary examination is required for final confirmation.',
      ],
      'precautions': const [
        'Keep the animal isolated from other animals if symptoms look contagious.',
        'Monitor temperature, appetite, and visible lesions closely.',
      ],
      'recommendations': [
        aiAnalysis['recommendation'] ?? 'Keep the animal under observation',
        'Provide clean food and fresh water',
        'Contact a veterinarian immediately if symptoms worsen',
      ],
      'treatment': aiAnalysis['treatment'] ?? 'Consult a veterinarian before starting medication.',
    };
  }

  static Future<({int? caseId, Map<String, dynamic> result})> submitOrUpdate({
    required String token,
    required int? activeCaseId,
    required String animalType,
    required String location,
    required String fever,
    required String appetite,
    required String lesions,
    required String notes,
    required String language,
    XFile? selectedImage,
    Uint8List? selectedImageBytes,
  }) async {
    String imageUrl = '';
    bool usedImage = false;
    Map<String, dynamic> aiAnalysis;

    if (selectedImageBytes != null && selectedImage != null) {
      usedImage = true;
      aiAnalysis = await ApiService.analyzeImage(token, selectedImageBytes, selectedImage.name);
      imageUrl = aiAnalysis['imageUrl']?.toString() ?? 'web-image-selected';
    } else if (!kIsWeb && selectedImage != null) {
      usedImage = true;
      final bytes = await File(selectedImage.path).readAsBytes();
      aiAnalysis = await ApiService.analyzeImage(token, bytes, selectedImage.name);
      imageUrl = aiAnalysis['imageUrl']?.toString() ?? selectedImage.path;
    } else {
      aiAnalysis = await ApiService.predictDisease(token, {
        'animalType': animalType,
        'fever': fever,
        'appetite': appetite,
        'lesions': lesions,
        'notes': notes,
        'symptoms': [fever, appetite, lesions],
        'language': language,
      });
    }

    final payload = {
      'animalType': animalType,
      'breed': '',
      'age': '0',
      'weight': '0',
      'location': location,
      'fever': fever,
      'appetite': appetite,
      'lesions': lesions,
      'notes': notes,
      if (imageUrl.isNotEmpty) 'imageUrl': imageUrl,
      'aiAnalysis': aiAnalysis,
    };

    final response = activeCaseId != null
        ? await ApiService.updateCase(token, activeCaseId, payload)
        : await ApiService.submitCase(token, payload);

    return (
      caseId: (response['caseId'] as num?)?.toInt() ?? activeCaseId,
      result: mapAiResponse(aiAnalysis, fever: fever, appetite: appetite, lesions: lesions, usedImage: usedImage),
    );
  }

  static Future<String> sendChat({
    required String token,
    required String query,
    required String language,
    required String animalType,
    required String fever,
    required String appetite,
    required String lesions,
    required String notes,
    required Map<String, dynamic> aiResult,
    required List<AiChatMessage> historyMessages,
  }) async {
    final history = historyMessages.map((m) => {'role': m.isUser ? 'user' : 'assistant', 'content': m.text}).toList();
    final res = await ApiService.chatWithAi(
      token,
      query: query,
      language: language,
      conversationHistory: history,
      caseContext: {
        'animalType': animalType,
        'diseaseName': aiResult['diseaseName'],
        'confidence': aiResult['confidence'],
        'fever': fever,
        'appetite': appetite,
        'lesions': lesions,
        'notes': notes,
        'treatment': aiResult['treatment'],
      },
    );
    return (res['reply'] ?? '').toString();
  }

  static Future<({XFile file, Uint8List? bytes})?> pickImage(
    BuildContext context,
    ImageSource source, {
    required ValueChanged<String> onError,
  }) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source, imageQuality: 85);
      if (pickedFile == null) return null;
      final bytes = kIsWeb ? await pickedFile.readAsBytes() : null;
      if (context.mounted && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      return (file: pickedFile, bytes: bytes);
    } catch (error) {
      onError('Unable to access image: $error');
      return null;
    }
  }

  static void showImageSourceSheet(BuildContext context, ValueChanged<ImageSource> onSelect) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassContainer(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Color(0xFF2563EB)),
              title: const Text('Take Photo', style: TextStyle(color: Colors.black87)),
              onTap: () => onSelect(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.image, color: Color(0xFF2563EB)),
              title: const Text('Choose from Gallery', style: TextStyle(color: Colors.black87)),
              onTap: () => onSelect(ImageSource.gallery),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
