import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class HomeController extends GetxController {
  final box = GetStorage();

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
    if (token != null) {
      isLoggedIn.value = true;
      userName.value = box.read('user_name') ?? '';
      userEmail.value = box.read('user_email') ?? '';
      userPhotoUrl.value = box.read('user_photo') ?? '';
      userRole.value = box.read('user_role') ?? 'Anggota';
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
    userPhotoUrl.value = photo;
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