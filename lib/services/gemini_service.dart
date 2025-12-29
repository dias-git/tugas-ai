import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  // Gunakan API Key Anda yang sudah valid
  static const String _apiKey = 'AIzaSyBmTmclh90hs1vddwhtNDklloDxVJ-IyJ4';

  static Future<String> sendPrompt(String prompt) async {
    // SDK akan mengatur endpoint v1beta secara otomatis
    final model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
    );

    try {
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);

      return response.text ?? "AI tidak memberikan respon.";
    } catch (e) {
      return "Terjadi kesalahan sistem: $e";
    }
  }
}
