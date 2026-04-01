// import 'package:get/get.dart';
// import 'package:e_perpustakaan/app/data/models/post_model.dart';
// import 'package:e_perpustakaan/app/services/book_service.dart';

// class BookController extends GetxController {
//   final BookService _service = BookService();

//   // ─── State ────────────────────────────────────────────────
//   RxList<Post> allBooks = <Post>[].obs;
//   RxList<Post> popularBooks = <Post>[].obs;
//   RxList<Post> latestBooks = <Post>[].obs;
//   RxList<Post> searchResults = <Post>[].obs;

//   RxBool isLoadingAll = false.obs;
//   RxBool isLoadingPopular = false.obs;
//   RxBool isLoadingLatest = false.obs;
//   RxBool isLoadingSearch = false.obs;

//   RxString errorMessage = ''.obs;
//   RxString searchQuery = ''.obs;

//   // Pagination
//   RxInt currentPage = 1.obs;
//   RxBool hasMoreData = true.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchPopularBooks();
//     fetchLatestBooks();

//     // Debounce search saat searchQuery berubah
//     debounce(
//       searchQuery,
//       (val) {
//         if (val.toString().isNotEmpty) {
//           searchBooks(val.toString());
//         } else {
//           searchResults.clear();
//         }
//       },
//       time: const Duration(milliseconds: 500),
//     );
//   }

//   // ─── Fetch Popular Books ───────────────────────────────────
//   Future<void> fetchPopularBooks() async {
//     try {
//       isLoadingPopular(true);
//       errorMessage('');

//       final response = await _service.getPopularBooks(limit: 8);

//       if (response.statusCode == 200) {
//         final data = _parseBookList(response.body);
//         popularBooks.assignAll(data);
//       } else {
//         errorMessage('Gagal memuat buku populer');
//       }
//     } catch (e) {
//       errorMessage('Terjadi kesalahan: $e');
//     } finally {
//       isLoadingPopular(false);
//     }
//   }

//   // ─── Fetch Latest Books ────────────────────────────────────
//   Future<void> fetchLatestBooks() async {
//     try {
//       isLoadingLatest(true);
//       errorMessage('');

//       final response = await _service.getLatestBooks(limit: 6);

//       if (response.statusCode == 200) {
//         final data = _parseBookList(response.body);
//         latestBooks.assignAll(data);
//       } else {
//         errorMessage('Gagal memuat buku terbaru');
//       }
//     } catch (e) {
//       errorMessage('Terjadi kesalahan: $e');
//     } finally {
//       isLoadingLatest(false);
//     }
//   }

//   // ─── Fetch All Books (dengan pagination) ──────────────────
//   Future<void> fetchAllBooks({bool refresh = false}) async {
//     if (refresh) {
//       currentPage(1);
//       hasMoreData(true);
//       allBooks.clear();
//     }

//     if (!hasMoreData.value) return;

//     try {
//       isLoadingAll(true);
//       errorMessage('');

//       final response = await _service.getAllBooks(page: currentPage.value);

//       if (response.statusCode == 200) {
//         final body = response.body;

//         // Handle pagination response: { data: [...], current_page, last_page }
//         List<Post> data = [];
//         if (body is Map && body['data'] != null) {
//           data = _parseBookList(body['data']);
//           final lastPage = body['last_page'] ?? 1;
//           hasMoreData(currentPage.value < lastPage);
//         } else {
//           // Handle array langsung
//           data = _parseBookList(body);
//           hasMoreData(false);
//         }

//         if (refresh) {
//           allBooks.assignAll(data);
//         } else {
//           allBooks.addAll(data);
//         }

//         currentPage(currentPage.value + 1);
//       } else {
//         errorMessage('Gagal memuat daftar buku');
//       }
//     } catch (e) {
//       errorMessage('Terjadi kesalahan: $e');
//     } finally {
//       isLoadingAll(false);
//     }
//   }

//   // ─── Search Books ──────────────────────────────────────────
//   Future<void> searchBooks(String keyword) async {
//     if (keyword.isEmpty) {
//       searchResults.clear();
//       return;
//     }

//     try {
//       isLoadingSearch(true);
//       errorMessage('');

//       final response = await _service.searchBooks(keyword);

//       if (response.statusCode == 200) {
//         final data = _parseBookList(response.body);
//         searchResults.assignAll(data);
//       } else {
//         errorMessage('Pencarian gagal');
//       }
//     } catch (e) {
//       errorMessage('Terjadi kesalahan: $e');
//     } finally {
//       isLoadingSearch(false);
//     }
//   }

//   // ─── Refresh semua data ────────────────────────────────────
//   Future<void> refreshAll() async {
//     await Future.wait([
//       fetchPopularBooks(),
//       fetchLatestBooks(),
//     ]);
//   }

//   // ─── Helper: parse response body ke List<Post> ─────────────
//   List<Post> _parseBookList(dynamic body) {
//     try {
//       List<dynamic> list = [];

//       if (body is List) {
//         list = body;
//       } else if (body is Map) {
//         // { data: [...] }
//         if (body['data'] is List) {
//           list = body['data'];
//         }
//         // { books: [...] }
//         else if (body['books'] is List) {
//           list = body['books'];
//         }
//       }

//       return list.map((item) => Post.fromJson(item)).toList();
//     } catch (e) {
//       print('Error parsing books: $e');
//       return [];
//     }
//   }

//   // ─── Helper: URL gambar ────────────────────────────────────
//   String getImageUrl(String foto) {
//     if (foto.isEmpty) return '';
//     if (foto.startsWith('http')) return foto;
//     return 'http://10.0.2.2:8000/storage/$foto';
//   }
// }