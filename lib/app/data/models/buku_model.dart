class Post {
  final int id;
  final String kodeBuku;
  final String judul;
  final String penulis;
  final Penerbit penerbit;
  final String tahunTerbit;
  final int idKategori;
  final String foto;
  final String deskripsi;
  final int idLokasi;
  final int stok;
  final String ratingAvg;
  final int ratingCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post({
    required this.id,
    required this.kodeBuku,
    required this.judul,
    required this.penulis,
    required this.penerbit,
    required this.tahunTerbit,
    required this.idKategori,
    required this.foto,
    required this.deskripsi,
    required this.idLokasi,
    required this.stok,
    required this.ratingAvg,
    required this.ratingCount,
    required this.createdAt,
    required this.updatedAt,
  });
}

class Penerbit {
  final int id;
  final String namaPenerbit;
  final DateTime createdAt;
  final DateTime updatedAt;

  Penerbit({
    required this.id,
    required this.namaPenerbit,
    required this.createdAt,
    required this.updatedAt,
  });
}
