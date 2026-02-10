import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:e_perpustakaan/app/routes/app_pages.dart';
import 'package:e_perpustakaan/app/services/auth_service.dart';
import 'package:e_perpustakaan/app/utils/api_helper.dart';

class AuthController extends GetxController {
  final box = GetStorage();

  RxBool isPasswordHidden = true.obs;
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.toggle();
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading(true);
      errorMessage('');
      final service = AuthService();
      dynamic res;
      try {
        res = await service
            .login(email, password)
            .timeout(const Duration(seconds: 10), onTimeout: () {
          throw Exception('Request timed out');
        });
      } catch (e) {
        debugPrint('Login request failed: ${e.toString()}');
        rethrow;
      }

      debugPrint('Login response: status=${res.statusCode} body=${res.body}');

      if (ApiHelper.isSuccessResponse(res.statusCode)) {
        final body = res.body;

        String token = '';
        if (body is Map) {
          token = (body['token'] ??
              body['access_token'] ??
              (body['data'] is Map ? body['data']['token'] : null) ??
              '') as String;
        }

        if (token.isNotEmpty) {
          box.write('token', token);
        }
        box.write('email', email);

        Get.offAllNamed(Routes.DASHBOARD);

        Get.snackbar(
          'Sukses',
          'Login berhasil',
          backgroundColor: const Color(0xFF10B981),
          colorText: Colors.white,
        );
      } else {
        String message;
        if (res.statusCode == 422 || res.statusCode == 400) {
          if (res.body is Map && res.body['errors'] != null) {
            final errors = res.body['errors'] as Map;
            message = errors.values
                .map((v) => v is List ? v.join(' ') : v.toString())
                .join(' ');
          } else if (res.body is Map && res.body['message'] != null) {
            message = res.body['message'].toString();
          } else {
            message = ApiHelper.getErrorMessage(res.statusCode);
          }
        } else if (res.statusCode == 401) {
          message = (res.body is Map && res.body['message'] != null)
              ? res.body['message'].toString()
              : 'Unauthorized';
        } else if (res.statusCode == null) {
          message = 'No response from server (network error)';
        } else {
          message = 'Server responded ${res.statusCode}: ${res.body}';
        }

        errorMessage(message);
        Get.snackbar(
          'Error',
          message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      errorMessage('Login gagal: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Login gagal',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
