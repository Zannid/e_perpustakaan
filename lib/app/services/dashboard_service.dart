// import 'package:get/get.dart';
// import '../utils/api.dart';
// import '../utils/api_helper.dart';
// import '../data/models/latests_book.dart';

// class DashboardService extends GetConnect {
//   @override
//   void onInit() {
//     httpClient.defaultContentType = 'application/json';
//     httpClient.addRequestModifier<dynamic>((request) {
//       request.headers.addAll(BaseUrl.defaultHeaders);
//       return request;
//     });
//     super.onInit();
//   }

//   Future<Response<List<LatestBook>>> fetchLatestBooks() {
//     return get<List<LatestBook>>(
//       BaseUrl.latestBooks,
//       headers: ApiHelper.getAuthHeaders(),
//       decoder: (response) {
//         if (response is List) {
//           return response
//               .map((e) => LatestBook.fromJson(e as Map<String, dynamic>))
//               .toList();
//         }
//         return [];
//       },
//     );
//   }

//   Future<Response<dynamic>> fetchLatestEbooks() {
//     return get(
//       BaseUrl.latestEbooks,
//       headers: ApiHelper.getAuthHeaders(),
//     );
//   }

//   Future<Response<dynamic>> fetchLatestVideos() {
//     return get(
//       BaseUrl.latestVideos,
//       headers: ApiHelper.getAuthHeaders(),
//     );
//   }
// }
