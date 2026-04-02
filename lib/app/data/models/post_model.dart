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

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] ?? 0,
      kodeBuku: json['kode_buku'] ?? '',
      judul: json['judul'] ?? '',
      penulis: json['penulis'] ?? '',
      penerbit: json['penerbit'] != null
          ? Penerbit.fromJson(json['penerbit'])
          : Penerbit.empty(),
      tahunTerbit: json['tahun_terbit']?.toString() ?? '',
      idKategori: json['id_kategori'] ?? 0,
      foto: json['foto'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      idLokasi: json['id_lokasi'] ?? 0,
      stok: json['stok'] ?? 0,
      ratingAvg: json['rating_avg']?.toString() ?? '0',
      ratingCount: json['rating_count'] ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at']) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at']) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kode_buku': kodeBuku,
      'judul': judul,
      'penulis': penulis,
      'penerbit': penerbit.toJson(),
      'tahun_terbit': tahunTerbit,
      'id_kategori': idKategori,
      'foto': foto,
      'deskripsi': deskripsi,
      'id_lokasi': idLokasi,
      'stok': stok,
      'rating_avg': ratingAvg,
      'rating_count': ratingCount,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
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

  factory Penerbit.fromJson(Map<String, dynamic> json) {
    return Penerbit(
      id: json['id'] ?? 0,
      namaPenerbit: json['nama_penerbit'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at']) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at']) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  factory Penerbit.empty() {
    return Penerbit(
      id: 0,
      namaPenerbit: '-',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_penerbit': namaPenerbit,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
