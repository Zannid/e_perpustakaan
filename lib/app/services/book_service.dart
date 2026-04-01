import 'package:get/get.dart';
import '../utils/api.dart';
import '../utils/api_helper.dart';

class BookService extends GetConnect {
  @override
  void onInit() {
    httpClient.defaultContentType = 'application/json';
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers.addAll(BaseUrl.defaultHeaders);
      return request;
    });
    super.onInit();
  }

  /// Ambil semua buku (dengan optional query params: page, per_page)
  Future<Response> getAllBooks({int page = 1, int perPage = 10}) {
    return get(
      '${BaseUrl.allBooks}?page=$page&per_page=$perPage',
      headers: ApiHelper.getAuthHeaders(),
    );
  }

  /// Ambil buku terbaru
  Future<Response> getLatestBooks({int limit = 10}) {
    return get(
      '${BaseUrl.latestBooks}?limit=$limit',
      headers: ApiHelper.getAuthHeaders(),
    );
  }

  /// Ambil buku populer
  Future<Response> getPopularBooks({int limit = 10}) {
    return get(
      '${BaseUrl.popularBooks}?limit=$limit',
      headers: ApiHelper.getAuthHeaders(),
    );
  }

  /// Cari buku berdasarkan keyword
  Future<Response> searchBooks(String keyword, {int page = 1}) {
    return get(
      '${BaseUrl.searchBooks}?q=$keyword&page=$page',
      headers: ApiHelper.getAuthHeaders(),
    );
  }

  /// Ambil detail buku berdasarkan id
  Future<Response> getBookDetail(int id) {
    return get(
      BaseUrl.bookDetail(id),
      headers: ApiHelper.getAuthHeaders(),
    );
  }

  /// Ambil semua kategori
  Future<Response> getCategories() {
    return get(
      BaseUrl.categories,
      headers: ApiHelper.getAuthHeaders(),
    );
  }
}
