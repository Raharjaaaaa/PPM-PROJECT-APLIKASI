/// Simulasi server: mengembalikan data contoh dengan Future.delayed().
class LapakService {
  Future<List<Map<String, dynamic>>> fetchBarang() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      {'id': 1, 'nama': 'Kalkulus Edisi 9', 'kategori': 'Buku', 'harga': 45000, 'kondisi': 'Bekas - Baik', 'penjual': 'Rina', 'fakultas': 'Teknik'},
      {'id': 2, 'nama': 'Novel Laskar Pelangi', 'kategori': 'Buku', 'harga': 20000, 'kondisi': 'Bekas - Lumayan', 'penjual': 'Dimas', 'fakultas': 'FKIP'},
      {'id': 3, 'nama': 'Kipas Angin Mini', 'kategori': 'Elektronik', 'harga': 35000, 'kondisi': 'Bekas - Baik', 'penjual': 'Sinta', 'fakultas': 'Ekonomi'},
      {'id': 4, 'nama': 'Lampu Belajar LED', 'kategori': 'Elektronik', 'harga': 25000, 'kondisi': 'Seperti baru', 'penjual': 'Fajar', 'fakultas': 'Teknik'},
      {'id': 5, 'nama': 'Jaket Almamater L', 'kategori': 'Fashion', 'harga': 60000, 'kondisi': 'Bekas - Baik', 'penjual': 'Nadia', 'fakultas': 'Hukum'},
      {'id': 6, 'nama': 'Kemeja Flanel', 'kategori': 'Fashion', 'harga': 30000, 'kondisi': 'Bekas - Baik', 'penjual': 'Bagas', 'fakultas': 'Pertanian'},
      {'id': 7, 'nama': 'Rak Buku Kayu', 'kategori': 'Perabot', 'harga': 75000, 'kondisi': 'Bekas - Lumayan', 'penjual': 'Putri', 'fakultas': 'FKIP'},
      {'id': 8, 'nama': 'Kasur Lipat', 'kategori': 'Perabot', 'harga': 120000, 'kondisi': 'Bekas - Baik', 'penjual': 'Rizky', 'fakultas': 'Ekonomi'},
    ];
  }

  Future<List<Map<String, dynamic>>> fetchJanji() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return [
      {'id': 1, 'barang': 'Kalkulus Edisi 9', 'lokasi': 'Perpustakaan', 'waktu': 'Senin, 10.00', 'selesai': false},
      {'id': 2, 'barang': 'Kipas Angin Mini', 'lokasi': 'Kantin Teknik', 'waktu': 'Selasa, 12.30', 'selesai': false},
      {'id': 3, 'barang': 'Jaket Almamater L', 'lokasi': 'Gerbang Utama', 'waktu': 'Rabu, 15.00', 'selesai': false},
      {'id': 4, 'barang': 'Lampu Belajar LED', 'lokasi': 'Masjid Kampus', 'waktu': 'Kamis, 13.00', 'selesai': false},
      {'id': 5, 'barang': 'Rak Buku Kayu', 'lokasi': 'Parkiran FKIP', 'waktu': 'Jumat, 16.00', 'selesai': false},
      {'id': 6, 'barang': 'Novel Laskar Pelangi', 'lokasi': 'Taman Kampus', 'waktu': 'Sabtu, 09.00', 'selesai': true},
    ];
  }

  Future<List<Map<String, dynamic>>> fetchKabar() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return [
      {'id': 1, 'judul': 'Tips COD aman', 'isi': 'Bertemulah di area ramai kampus seperti perpustakaan atau kantin, jangan di tempat sepi.', 'tanggal': '20 Nov 2026', 'penting': true},
      {'id': 2, 'judul': 'Bazar Barang Bekas', 'isi': 'Bazar akhir semester digelar di lapangan kampus, daftar lapak gratis untuk mahasiswa.', 'tanggal': '22 Nov 2026', 'penting': false},
      {'id': 3, 'judul': 'Waspada penipuan transfer', 'isi': 'Jangan transfer uang muka ke akun yang belum dikenal. Utamakan bayar saat barang diterima.', 'tanggal': '23 Nov 2026', 'penting': true},
      {'id': 4, 'judul': 'Cek kondisi barang', 'isi': 'Coba barang elektronik langsung di tempat sebelum membayar.', 'tanggal': '24 Nov 2026', 'penting': false},
      {'id': 5, 'judul': 'Jam layanan titik temu', 'isi': 'Pos satpam gerbang utama bisa dijadikan titik temu sampai pukul 17.00.', 'tanggal': '25 Nov 2026', 'penting': false},
    ];
  }
}