import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:e_perpustakaan/app/modules/auth/controllers/auth_controller.dart';

class LoginView extends GetView {
  LoginView({super.key});
  final AuthController c = Get.put(AuthController());

  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      body: Stack(
        children: [
          // Decorative dot pattern - top left
          Positioned(
            top: 60,
            left: 80,
            child: _buildDot(size: 7, opacity: 0.25),
          ),
          Positioned(
            top: 120,
            left: 140,
            child: _buildDot(size: 5, opacity: 0.18),
          ),
          Positioned(
            top: 200,
            left: 60,
            child: _buildDot(size: 7, opacity: 0.2),
          ),
          Positioned(
            top: 160,
            left: 200,
            child: _buildDot(size: 5, opacity: 0.15),
          ),
          // Decorative dot pattern - top right
          Positioned(
            top: 60,
            right: 80,
            child: _buildDot(size: 7, opacity: 0.25),
          ),
          Positioned(
            top: 120,
            right: 140,
            child: _buildDot(size: 5, opacity: 0.18),
          ),
          Positioned(
            top: 200,
            right: 60,
            child: _buildDot(size: 7, opacity: 0.2),
          ),
          // Decorative dot pattern - bottom left
          Positioned(
            bottom: 120,
            left: 80,
            child: _buildDot(size: 7, opacity: 0.18),
          ),
          Positioned(
            bottom: 80,
            left: 140,
            child: _buildDot(size: 5, opacity: 0.15),
          ),
          // Decorative dot pattern - bottom right
          Positioned(
            bottom: 180,
            right: 120,
            child: _buildDot(size: 5, opacity: 0.2),
          ),
          Positioned(
            bottom: 100,
            right: 80,
            child: _buildDot(size: 7, opacity: 0.18),
          ),
          // Decorative circles - corners
          Positioned(
            top: -60,
            left: -60,
            child: _buildCircleOutline(220),
          ),
          Positioned(
            top: -30,
            left: -30,
            child: _buildCircleOutline(140),
          ),
          Positioned(
            bottom: -60,
            right: -60,
            child: _buildCircleOutline(220),
          ),
          Positioned(
            bottom: -30,
            right: -30,
            child: _buildCircleOutline(140),
          ),

          // Main content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 420),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 32,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(36),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Logo
                        _buildLogo(),
                        const SizedBox(height: 12),

                        // App name
                        const Text(
                          'E-PERPUSTAKAAN',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF6B5CE7),
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Welcome text
                        const Text(
                          'Welcome to E-PERPUSTAKAAN 👋',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A2E),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Sign in to continue your journey',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF888888),
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Email field
                        _buildLabel('EMAIL'),
                        const SizedBox(height: 6),
                        _buildEmailField(),
                        const SizedBox(height: 16),

                        // Password field
                        _buildLabel('PASSWORD'),
                        const SizedBox(height: 6),
                        _buildPasswordField(),
                        const SizedBox(height: 12),

                        // Remember Me
                        _buildRememberMe(),
                        const SizedBox(height: 24),

                        // Sign In button
                        _buildSignInButton(),
                        const SizedBox(height: 12),

                        // Google button
                        _buildGoogleButton(),
                        const SizedBox(height: 20),

                        // Forgot password
                        TextButton(
                          onPressed: () {
                            Get.snackbar(
                              'Bantuan',
                              'Hubungi admin perpustakaan untuk reset password',
                              backgroundColor: const Color(0xFF6B5CE7),
                              colorText: Colors.white,
                            );
                          },
                          child: const Text(
                            'Forgot Your Password?',
                            style: TextStyle(
                              color: Color(0xFF6B5CE7),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),

                        // Create account
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'New on our platform? ',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF777777),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Navigate to register
                              },
                              child: const Text(
                                'Create an account',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF6B5CE7),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────

  Widget _buildDot({required double size, required double opacity}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF6B5CE7).withOpacity(opacity),
      ),
    );
  }

  Widget _buildCircleOutline(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF6B5CE7).withOpacity(0.12),
          width: 1.5,
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF6B5CE7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 10,
            top: 9,
            child: Container(
              width: 16,
              height: 22,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          Positioned(
            left: 18,
            top: 11,
            child: Container(
              width: 16,
              height: 22,
              decoration: BoxDecoration(
                color: const Color(0xFFC4B8FF),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Container(
              width: 20,
              height: 3,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF444444),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: emailC,
      keyboardType: TextInputType.emailAddress,
      style: const TextStyle(fontSize: 14, color: Color(0xFF333333)),
      decoration: InputDecoration(
        hintText: 'Enter your email',
        hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE5E5E5), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF6B5CE7), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE24B4A), width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE24B4A), width: 1.5),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Masukkan email';
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return Obx(
      () => TextFormField(
        controller: passwordC,
        obscureText: c.isPasswordHidden.value,
        style: const TextStyle(fontSize: 14, color: Color(0xFF333333)),
        decoration: InputDecoration(
          hintText: '············',
          hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
          filled: true,
          fillColor: const Color(0xFFFAFAFA),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          suffixIcon: IconButton(
            icon: Icon(
              c.isPasswordHidden.value
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: const Color(0xFF999999),
              size: 20,
            ),
            onPressed: c.togglePasswordVisibility,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E5E5), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFF6B5CE7), width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE24B4A), width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE24B4A), width: 1.5),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Masukkan password';
          return null;
        },
      ),
    );
  }

  Widget _buildRememberMe() {
    return Obx(
      () => Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: c.rememberMe.value,
              onChanged: (val) => c.rememberMe.value = val ?? false,
              activeColor: const Color(0xFF6B5CE7),
              side: const BorderSide(color: Color(0xFFCCCCCC), width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => c.rememberMe.value = !c.rememberMe.value,
            child: const Text(
              'Remember Me',
              style: TextStyle(fontSize: 13, color: Color(0xFF555555)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInButton() {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: c.isLoading.value
              ? null
              : () {
                  if (_formKey.currentState!.validate()) {
                    c.login(emailC.text, passwordC.text);
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6B5CE7),
            disabledBackgroundColor: const Color(0xFF6B5CE7).withOpacity(0.6),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: c.isLoading.value
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Text(
                  'Sign in',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildGoogleButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: () {
          // Google login handler
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE8D5D4), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google G logo
            SizedBox(
              width: 20,
              height: 20,
              child: CustomPaint(painter: _GoogleLogoPainter()),
            ),
            const SizedBox(width: 10),
            const Text(
              'Login with Google',
              style: TextStyle(
                color: Color(0xFFE44134),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Google logo painter
class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..style = PaintingStyle.fill;

    // Blue segment
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      -0.52,
      1.57,
      true,
      paint,
    );

    // Green segment
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      1.05,
      1.57,
      true,
      paint,
    );

    // Yellow segment
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      2.62,
      1.57,
      true,
      paint,
    );

    // Red segment
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      -2.09,
      1.57,
      true,
      paint,
    );

    // White center circle
    paint.color = Colors.white;
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.35,
      paint,
    );

    // Blue right bar (the G shape)
    paint.color = const Color(0xFF4285F4);
    canvas.drawRect(
      Rect.fromLTWH(size.width / 2, size.height * 0.38, size.width * 0.45,
          size.height * 0.24),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
