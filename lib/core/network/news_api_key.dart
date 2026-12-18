import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiKey {
  static String get newsApiKey => dotenv.env['NEWS_API_KEY'] ?? '';
}