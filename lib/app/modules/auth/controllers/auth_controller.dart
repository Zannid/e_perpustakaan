import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:e_perpustakaan/app/routes/app_pages.dart';
import 'package:e_perpustakaan/app/services/auth_service.dart';
import 'package:e_perpustakaan/app/utils/api.dart';
import 'package:e_perpustakaan/app/modules/home/controllers/home_controller.dart';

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

      if (response.statusCode == BaseUrl.success ||
          response.statusCode == BaseUrl.created) {
        final body = response.body ?? {};

        String? token;
        if (body is Map) {
          token = body['token']?.toString() ??
              body['access_token']?.toString() ??
              (body['data'] is Map
                  ? body['data']['token']?.toString() ??
                      body['data']['access_token']?.toString()
                  : null);
        }

        if (token != null && token.isNotEmpty) {
          box.write('token', token);

          // Simpan email jika Remember Me aktif
          if (rememberMe.value) {
            box.write('remembered_email', email);
            box.write('remember_me', true);
          } else {
            box.remove('remembered_email');
            box.write('remember_me', false);
          }

          // Jika API balik data user langsung
          Map<String, dynamic>? userMap;
          if (body is Map) {
            if (body['user'] is Map<String, dynamic>) {
              userMap = Map<String, dynamic>.from(body['user']);
            } else if (body['data'] is Map<String, dynamic>) {
              final data = Map<String, dynamic>.from(body['data']);
              if (data['user'] is Map<String, dynamic>) {
                userMap = Map<String, dynamic>.from(data['user']);
              } else {
                userMap = data;
              }
            }
          }

          if (userMap == null || userMap.isEmpty) {
            final profileResp = await api.getProfile(token);
            if (profileResp.statusCode == BaseUrl.success &&
                profileResp.body != null &&
                profileResp.body['data'] is Map<String, dynamic>) {
              userMap = Map<String, dynamic>.from(profileResp.body['data']);
            }
          }

          final userName = userMap?['name']?.toString() ??
              userMap?['username']?.toString() ??
              '';
          final userEmail = userMap?['email']?.toString() ?? email;
          final userPhoto = userMap?['photo']?.toString() ??
              userMap?['avatar']?.toString() ??
              userMap?['foto']?.toString() ??
              '';
          final userRole = userMap?['role']?.toString() ?? 'Anggota';

          final homeC = Get.isRegistered<HomeController>()
              ? Get.find<HomeController>()
              : null;

          homeC?.setLoginData(
            name: userName,
            email: userEmail,
            photo: userPhoto,
            role: userRole,
          );

          box.write('user_name', userName);
          box.write('user_email', userEmail);
          box.write('user_photo', userPhoto);
          box.write('user_role', userRole);

          Get.offAllNamed(Routes.HOME);

          Get.snackbar(
            'Berhasil',
            'Login berhasil!',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );

          return;
        }

        Get.snackbar(
          'Gagal Login',
          'Token tidak ditemukan di response server',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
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
    box.remove('user_name');
    box.remove('user_email');
    box.remove('user_photo');
    box.remove('user_role');

    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().clearLoginData();
    }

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
