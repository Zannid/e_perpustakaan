import 'package:e_perpustakaan/app/modules/book/controller/book_controller.dart';
import 'package:get/get.dart';
import 'package:e_perpustakaan/app/modules/home/controllers/home_controller.dart';
import 'package:e_perpustakaan/app/modules/auth/controllers/auth_controller.dart';
// import 'package:e_perpustakaan/app/modules/book/controllers/book_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<BookController>(() => BookController());
  }
}
