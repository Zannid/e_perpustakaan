import 'package:e_perpustakaan/app/modules/book/controller/book_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:e_perpustakaan/app/modules/auth/views/login_view.dart';
import 'package:e_perpustakaan/app/modules/profile/views/profile_view.dart';
// import 'package:e_perpustakaan/app/modules/peminjaman/views/peminjaman_view.dart';
import 'package:e_perpustakaan/app/modules/home/controllers/home_controller.dart';
// import 'package:e_perpustakaan/app/modules/book/controllers/book_controller.dart';
import 'package:e_perpustakaan/app/data/models/post_model.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      body: Obx(() => _buildPage(controller.currentIndex.value)),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return _HomeTab();
      // case 1:
      //   return BukuView();
      // case 2:
      //   return PeminjamanView();
      case 3:
        return const ProfileView();
      default:
        return _HomeTab();
    }
  }

  Widget _buildBottomNav() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.home_rounded, Icons.home_outlined, 'Home'),
                _navItem(1, Icons.menu_book_rounded, Icons.menu_book_outlined,
                    'Buku'),
                _navItem(2, Icons.swap_horiz_rounded, Icons.swap_horiz_outlined,
                    'Pinjam'),
                _navItem(3, Icons.person_rounded, Icons.person_outline_rounded,
                    'Profil'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(
      int index, IconData activeIcon, IconData inactiveIcon, String label) {
    final isActive = controller.currentIndex.value == index;
    return GestureDetector(
      onTap: () => controller.currentIndex.value = index,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF6B5CE7).withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : inactiveIcon,
              color:
                  isActive ? const Color(0xFF6B5CE7) : const Color(0xFF999999),
              size: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: isActive
                    ? const Color(0xFF6B5CE7)
                    : const Color(0xFF999999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── HOME TAB ──────────────────────────────────────────────────────────────────

class _HomeTab extends StatelessWidget {
  final HomeController homeC = Get.find<HomeController>();
  final BookController bookC = Get.find<BookController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        color: const Color(0xFF6B5CE7),
        onRefresh: () => bookC.refreshAll(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Obx(() {
            // Jika ada hasil pencarian, tampilkan hasil search
            final isSearching = bookC.searchQuery.value.isNotEmpty;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildSearchBar(),
                const SizedBox(height: 16),
                if (isSearching) ...[
                  _buildSearchResults(),
                ] else ...[
                  _buildCategoryChips(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Buku Populer', onSeeAll: () {
                    homeC.currentIndex.value = 1;
                  }),
                  const SizedBox(height: 12),
                  _buildPopularBooks(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Baru Ditambahkan', onSeeAll: () {
                    homeC.currentIndex.value = 1;
                  }),
                  const SizedBox(height: 12),
                  _buildLatestBooks(),
                ],
                const SizedBox(height: 32),
              ],
            );
          }),
        ),
      ),
    );
  }

  // ─── Header ────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      decoration: const BoxDecoration(
        color: Color(0xFF6B5CE7),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.menu_book_rounded,
                        color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'E-PERPUSTAKAAN',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              Obx(
                () => GestureDetector(
                  onTap: () {
                    if (homeC.isLoggedIn.value) {
                      homeC.currentIndex.value = 3;
                    } else {
                      Get.to(() => LoginView());
                    }
                  },
                  child: homeC.isLoggedIn.value
                      ? CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white.withOpacity(0.2),
                          backgroundImage: homeC.userPhotoUrl.value.isNotEmpty
                              ? NetworkImage(homeC.userPhotoUrl.value)
                              : null,
                          child: homeC.userPhotoUrl.value.isEmpty
                              ? Text(
                                  homeC.userName.value.isNotEmpty
                                      ? homeC.userName.value[0].toUpperCase()
                                      : 'U',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                )
                              : null,
                        )
                      : Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Color(0xFF6B5CE7),
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Obx(
            () => Text(
              homeC.isLoggedIn.value
                  ? 'Halo, ${homeC.userName.value} 👋'
                  : 'Selamat Datang 👋',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Temukan buku favoritmu hari ini',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _statChip(Icons.menu_book_rounded, '2.400+ Buku'),
              const SizedBox(width: 10),
              _statChip(Icons.people_rounded, '1.200+ Anggota'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white70, size: 14),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // ─── Search Bar ────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Obx(
        () => TextField(
          onChanged: (val) => bookC.searchQuery.value = val,
          style: const TextStyle(fontSize: 14, color: Color(0xFF333333)),
          decoration: InputDecoration(
            hintText: 'Cari judul, penulis, atau penerbit...',
            hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13),
            prefixIcon: const Icon(Icons.search_rounded,
                color: Color(0xFF6B5CE7), size: 20),
            suffixIcon: bookC.isLoadingSearch.value
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xFF6B5CE7),
                      ),
                    ),
                  )
                : bookC.searchQuery.value.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded,
                            color: Color(0xFF999999), size: 18),
                        onPressed: () {
                          bookC.searchQuery.value = '';
                          bookC.searchResults.clear();
                        },
                      )
                    : null,
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  const BorderSide(color: Color(0xFFE5E5E5), width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  const BorderSide(color: Color(0xFF6B5CE7), width: 1.5),
            ),
          ),
        ),
      ),
    );
  }

  // ─── Search Results ────────────────────────────────────────
  Widget _buildSearchResults() {
    return Obx(() {
      if (bookC.isLoadingSearch.value) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: List.generate(
              3,
              (_) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _shimmerCard(width: double.infinity, height: 85),
              ),
            ),
          ),
        );
      }

      if (bookC.searchResults.isEmpty) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: Center(
            child: Column(
              children: [
                const Icon(Icons.search_off_rounded,
                    color: Color(0xFFCCCCCC), size: 48),
                const SizedBox(height: 12),
                Text(
                  'Buku "${bookC.searchQuery.value}" tidak ditemukan',
                  style:
                      const TextStyle(color: Color(0xFF888888), fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${bookC.searchResults.length} hasil untuk "${bookC.searchQuery.value}"',
              style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF888888),
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            ...bookC.searchResults.map((b) => _latestBookCard(b)),
          ],
        ),
      );
    });
  }

  // ─── Category Chips ────────────────────────────────────────
  Widget _buildCategoryChips() {
    final categories = [
      'Semua',
      'Pelajaran',
      'Novel',
      'Sains',
      'Sejarah',
      'Teknologi'
    ];
    return SizedBox(
      height: 36,
      child: Obx(
        () => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final isSelected = homeC.selectedCategory.value == i;
            return GestureDetector(
              onTap: () => homeC.selectedCategory.value = i,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6B5CE7) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF6B5CE7)
                        : const Color(0xFFE5E5E5),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  categories[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : const Color(0xFF777777),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ─── Section Title ─────────────────────────────────────────
  Widget _buildSectionTitle(String title, {VoidCallback? onSeeAll}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              )),
          GestureDetector(
            onTap: onSeeAll,
            child: const Text('Lihat Semua',
                style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B5CE7),
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  // ─── Popular Books ─────────────────────────────────────────
  Widget _buildPopularBooks() {
    return Obx(() {
      if (bookC.isLoadingPopular.value) {
        return SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: 4,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, __) => _shimmerCard(width: 130, height: 200),
          ),
        );
      }

      if (bookC.popularBooks.isEmpty) {
        return const SizedBox(
          height: 80,
          child: Center(
            child: Text('Belum ada buku populer',
                style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
          ),
        );
      }

      return SizedBox(
        height: 200,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: bookC.popularBooks.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (_, i) => _popularBookCard(bookC.popularBooks[i]),
        ),
      );
    });
  }

  Widget _popularBookCard(Post book) {
    final colors = [
      const Color(0xFF6B5CE7),
      const Color(0xFF3B82F6),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFFEC4899),
    ];
    final color = colors[book.id % colors.length];

    return Container(
      width: 130,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: SizedBox(
              height: 120,
              width: double.infinity,
              child: book.foto.isNotEmpty
                  ? Image.network(
                      bookC.getImageUrl(book.foto),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _coverPlaceholder(color),
                    )
                  : _coverPlaceholder(color),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.judul,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  book.penulis,
                  style:
                      const TextStyle(fontSize: 10, color: Color(0xFF888888)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: Color(0xFFF59E0B), size: 12),
                    const SizedBox(width: 2),
                    Text(
                      double.tryParse(book.ratingAvg)?.toStringAsFixed(1) ??
                          '0.0',
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF555555)),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(${book.ratingCount})',
                      style: const TextStyle(
                          fontSize: 10, color: Color(0xFF999999)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Latest Books ──────────────────────────────────────────
  Widget _buildLatestBooks() {
    return Obx(() {
      if (bookC.isLoadingLatest.value) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: List.generate(
              3,
              (_) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _shimmerCard(width: double.infinity, height: 85),
              ),
            ),
          ),
        );
      }

      if (bookC.latestBooks.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(20),
          child: Center(
            child: Text('Belum ada buku terbaru',
                style: TextStyle(color: Color(0xFF888888), fontSize: 13)),
          ),
        );
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: bookC.latestBooks.map((b) => _latestBookCard(b)).toList(),
        ),
      );
    });
  }

  Widget _latestBookCard(Post book) {
    final colors = [
      const Color(0xFF6B5CE7),
      const Color(0xFF3B82F6),
      const Color(0xFF10B981),
      const Color(0xFFF59E0B),
      const Color(0xFFEC4899),
    ];
    final color = colors[book.id % colors.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 50,
              height: 65,
              child: book.foto.isNotEmpty
                  ? Image.network(
                      bookC.getImageUrl(book.foto),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _coverPlaceholder(color),
                    )
                  : _coverPlaceholder(color),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.judul,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(book.penulis,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF888888))),
                const SizedBox(height: 2),
                Text(book.penerbit.namaPenerbit,
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFFAAAAAA))),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Stok: ${book.stok}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.star_rounded,
                        color: Color(0xFFF59E0B), size: 12),
                    const SizedBox(width: 2),
                    Text(
                      double.tryParse(book.ratingAvg)?.toStringAsFixed(1) ??
                          '0.0',
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF555555)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          book.stok > 0
              ? GestureDetector(
                  onTap: () {
                    // TODO: navigate ke detail / peminjaman
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6B5CE7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text('Pinjam',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ),
                )
              : Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('Habis',
                      style: TextStyle(
                          color: Color(0xFF999999),
                          fontSize: 11,
                          fontWeight: FontWeight.w600)),
                ),
        ],
      ),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────
  Widget _coverPlaceholder(Color color) {
    return Container(
      color: color.withOpacity(0.12),
      child: Center(
        child: Icon(Icons.menu_book_rounded, color: color, size: 28),
      ),
    );
  }

  Widget _shimmerCard({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFE8E8E8),
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}
