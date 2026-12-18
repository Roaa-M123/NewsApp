import 'package:flutter_dotenv/flutter_dotenv.dart';

class AiConfig {
  static String get aiApiKey => dotenv.env['AI_API_KEY'] ?? '';

  static const String baseUrl = 'https://api.groq.com/openai/v1';

  static const String model = 'openai/gpt-oss-20b';
}

