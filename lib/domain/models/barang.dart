class Barang {
  final int id;
  final String nama;
  final String kategori;
  final int harga;
  final String kondisi;
  final String penjual;
  final String fakultas;

  const Barang({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.kondisi,
    required this.penjual,
    required this.fakultas,
  });

  static const List<String> kategoriList = [
    'Buku',
    'Elektronik',
    'Fashion',
    'Perabot',
  ];

  factory Barang.fromJson(Map<String, dynamic> json) {
    return Barang(
      id: json['id'] as int,
      nama: json['nama'] as String,
      kategori: json['kategori'] as String,
      harga: json['harga'] as int,
      kondisi: json['kondisi'] as String,
      penjual: json['penjual'] as String,
      fakultas: json['fakultas'] as String,
    );
  }
}