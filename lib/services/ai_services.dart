import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class AiService {
  static Future<String> generateSummary(String jobTitle) async {
    try {
      final apiKey = dotenv.env['GEMINI_API_KEY'];
      if (apiKey == null || apiKey.isEmpty) {
        return "Error: API Key nahi mili. .env file check kar.";
      }

      final model = GenerativeModel(
        model: 'gemini-2.5-flash-lite',
        apiKey: apiKey,
      );

      final prompt =
          '''
      You are an expert resume writer. 
      Write a powerful, highly professional 3-line summary for a resume. 
      The candidate's Job Title / Role is: $jobTitle
      
      Strict Rule: Return ONLY the summary text. Do not say "Here is the summary" or add any quotes.
      ''';

      final response = await model.generateContent([Content.text(prompt)]);
      return response.text?.trim() ?? "Summary generate nahi hui.";
    } catch (e) {
      print("🔥 ASLI AI ERROR: $e");
      return "Error: Network issue ya API limit reach ho gayi.";
    }
  }

  static Future<String> enhanceExperience(String role, String rawText) async {
    try {
      final apiKey = dotenv.env['GEMINI_API_KEY'];
      if (apiKey == null || apiKey.isEmpty) return "Error: API Key missing.";

      final model = GenerativeModel(
        model: 'gemini-2.5-flash-lite',
        apiKey: apiKey,
      );

      final prompt =
          '''
      You are an expert resume writer. 
      The candidate is applying for a "$role" role.
      Enhance the following raw experience text into a single, high-impact resume bullet point.
      Start with a strong action verb. Make it sound professional.
      
      Strict Rules: 
      1. Return ONLY the enhanced sentence. 
      2. Do NOT add bullet point symbols (like • or -). 
      3. Do NOT add conversational filler like "Here is the enhanced version".
      
      Raw Text: $rawText
      ''';

      final response = await model.generateContent([Content.text(prompt)]);
      return response.text?.trim() ?? "AI enhance nahi kar paya.";
    } catch (e) {
      print("🔥 ASLI AI ERROR: $e");
      return "Error: Network ya API issue.";
    }
  }

  static Future<List<String>> suggestSkills(String jobTitle) async {
  try {
    final apiKey = dotenv.env['GEMINI_API_KEY'];
    final model = GenerativeModel(model: 'gemini-2.5-flash-lite', apiKey: apiKey!);

    final prompt = '''
    You are an expert career coach. 
    List the top 8-10 essential technical skills for a "$jobTitle" role.
    
    Strict Rules:
    1. Return ONLY the skill names separated by commas.
    2. Do NOT add numbers, bullet points, or any other text.
    3. Example Output: Flutter, Dart, Firebase, Git, Bloc, Provider
    ''';

    final response = await model.generateContent([Content.text(prompt)]);
    String result = response.text?.trim() ?? "";
    
    // String ko tod kar List mein badlo
    if (result.isNotEmpty) {
      return result.split(',').map((s) => s.trim()).toList();
    }
    return [];
  } catch (e) {
    print("🔥 AI ERROR: $e");
    return [];
  }
}
}
