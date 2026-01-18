import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String get movieApiKey => _get('MOVIE_DB_API_KEY');
   static String get baseUrl => _get('BASE_URL');

  static String _get(String key, {String fallback = ''}) {
    return dotenv.env[key] ?? fallback;
  }
}
