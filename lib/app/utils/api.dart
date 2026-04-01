class BaseUrl {
  static const String _base = 'http://10.0.2.2:8000/api';

  // Auth endpoints
  static String login = '$_base/login';
  static String register = '$_base/register';
  static String logout = '$_base/logout';

  // User profile
  static String profile = '$_base/profile';

  // Book endpoints
  static String allBooks = '$_base/books';
  static String latestBooks = '$_base/books/latest';
  static String popularBooks = '$_base/books/popular';
  static String searchBooks = '$_base/books/search';
  static String bookDetail(int id) => '$_base/books/$id';

  // Category endpoints
  static String categories = '$_base/books/categories';

  // Storage URL untuk gambar
  static String storageUrl = 'http://10.0.2.2:8000/storage';
  static String imageUrl(String path) => '$storageUrl/$path';

  // Headers
  static Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  static Map<String, String> authHeaders(String token) => {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

  // Status codes
  static int success = 200;
  static int created = 201;
  static int badRequest = 400;
  static int unauthorized = 401;
  static int notFound = 404;
  static int serverError = 500;
}
