import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:e_perpustakaan/app/services/auth_service.dart';
import 'package:e_perpustakaan/app/utils/api_helper.dart';

class HomeController extends GetxController {
  final box = GetStorage();
  final AuthService _authService = AuthService();

  RxInt currentIndex = 0.obs;
  RxInt selectedCategory = 0.obs;

  // Auth state
  RxBool isLoggedIn = false.obs;
  RxString userName = ''.obs;
  RxString userEmail = ''.obs;
  RxString userPhotoUrl = ''.obs;
  RxString userRole = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  void _checkLoginStatus() {
    final token = box.read('token');
    if (token != null && token.toString().isNotEmpty) {
      isLoggedIn.value = true;
      userName.value = box.read('user_name') ?? '';
      userEmail.value = box.read('user_email') ?? '';
      userPhotoUrl.value = ApiHelper.getImageUrl(box.read('user_photo') ?? '');
      userRole.value = box.read('user_role') ?? 'Anggota';

      // fallback: jika field nama/email kosong, coba ambil profile dari server
      if (userName.value.isEmpty || userEmail.value.isEmpty) {
        fetchProfileFromServer(token.toString());
      }
    }
  }

  Future<void> fetchProfileFromServer(String token) async {
    try {
      final response = await _authService.getProfile(token);
      if (response.statusCode == 200 && response.body != null) {
        final data = response.body['data'] ?? response.body;
        if (data is Map<String, dynamic>) {
          setLoginData(
            name:
                data['name']?.toString() ?? data['username']?.toString() ?? '',
            email: data['email']?.toString() ?? '',
            photo: data['foto']?.toString() ??
                data['photo']?.toString() ??
                data['avatar']?.toString() ??
                '',
            role: data['role']?.toString() ?? 'Anggota',
          );
        }
      }
    } catch (_) {
      // ignore
    }
  }

  void setLoginData({
    required String name,
    required String email,
    String photo = '',
    String role = 'Anggota',
  }) {
    isLoggedIn.value = true;
    userName.value = name;
    userEmail.value = email;
    userPhotoUrl.value = photo.isNotEmpty ? ApiHelper.getImageUrl(photo) : '';
    userRole.value = role;

    box.write('user_name', name);
    box.write('user_email', email);
    box.write('user_photo', photo);
    box.write('user_role', role);
  }

  void clearLoginData() {
    isLoggedIn.value = false;
    userName.value = '';
    userEmail.value = '';
    userPhotoUrl.value = '';
    userRole.value = '';
  }
}
