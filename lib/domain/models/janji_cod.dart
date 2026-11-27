class JanjiCod {
  final int id;
  final String barang;
  final String lokasi;
  final String waktu;
  final bool selesai;

  const JanjiCod({
    required this.id,
    required this.barang,
    required this.lokasi,
    required this.waktu,
    required this.selesai,
  });

  factory JanjiCod.fromJson(Map<String, dynamic> json) {
    return JanjiCod(
      id: json['id'] as int,
      barang: json['barang'] as String,
      lokasi: json['lokasi'] as String,
      waktu: json['waktu'] as String,
      selesai: json['selesai'] as bool,
    );
  }

  JanjiCod copyWith({
    int? id,
    String? barang,
    String? lokasi,
    String? waktu,
    bool? selesai,
  }) {
    return JanjiCod(
      id: id ?? this.id,
      barang: barang ?? this.barang,
      lokasi: lokasi ?? this.lokasi,
      waktu: waktu ?? this.waktu,
      selesai: selesai ?? this.selesai,
    );
  }
}