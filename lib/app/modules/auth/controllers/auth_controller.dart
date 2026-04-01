import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:e_perpustakaan/app/routes/app_pages.dart';
import 'package:e_perpustakaan/app/services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService api = AuthService();
  final box = GetStorage();

  RxBool isLoading = false.obs;
  RxBool isPasswordHidden = true.obs;
  RxBool rememberMe = false.obs; // tambahan untuk Remember Me

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading(true);

      final response = await api.login(email, password);

      print("STATUS CODE: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {
        final token = response.body['token'];

        if (token != null) {
          box.write('token', token);

          // Simpan email jika Remember Me aktif
          if (rememberMe.value) {
            box.write('remembered_email', email);
            box.write('remember_me', true);
          } else {
            box.remove('remembered_email');
            box.write('remember_me', false);
          }

          Get.offAllNamed(Routes.HOME);

          Get.snackbar(
            'Berhasil',
            'Login berhasil!',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          'Gagal Login',
          response.body?['message'] ?? 'Email atau password salah',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> logout() async {
    final token = box.read('token');

    if (token != null) {
      await api.logout(token);
    }

    box.remove('token');

    Get.offAllNamed(Routes.LOGIN);

    Get.snackbar(
      'Logout',
      'Anda telah keluar',
      backgroundColor: Colors.grey,
      colorText: Colors.white,
    );
  }

  @override
  void onInit() {
    super.onInit();
    // Load status remember me dari storage saat controller diinisialisasi
    final savedRememberMe = box.read('remember_me') ?? false;
    rememberMe.value = savedRememberMe;
  }
}
