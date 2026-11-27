class Kabar {
  final int id;
  final String judul;
  final String isi;
  final String tanggal;
  final bool penting;

  const Kabar({
    required this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.penting,
  });

  factory Kabar.fromJson(Map<String, dynamic> json) {
    return Kabar(
      id: json['id'] as int,
      judul: json['judul'] as String,
      isi: json['isi'] as String,
      tanggal: json['tanggal'] as String,
      penting: json['penting'] as bool,
    );
  }
}