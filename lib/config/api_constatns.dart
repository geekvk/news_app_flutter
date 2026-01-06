class ApiConstants {
  // Get your API key from: https://newsapi.org/
  static const String apiKey = '3159295ccfb44f608c60466937839a3f';
  static const String baseUrl = 'https://newsapi.org/v2';

  static const String topHeadlines = '/top-headlines';
  static const String everything = '/everything';
  static const String sources = '/sources';

  // Categories
  static const List<String> categories = [
    'general',
    'business',
    'entertainment',
    'health',
    'science',
    'sports',
    'technology',
  ];

  // Countries
  static const List<String> countries = [
    'us',
    'gb',
    'ca',
    'au',
    'in',
  ];


}