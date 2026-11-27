import 'package:flutter/foundation.dart';

import '../../data/repositories/barang_repository.dart';
import '../../domain/models/barang.dart';

class DaftarBarangViewModel extends ChangeNotifier {
  DaftarBarangViewModel({required BarangRepository barangRepository})
      : _barangRepository = barangRepository;

  final BarangRepository _barangRepository;

  bool _isLoading = false;
  String? _error;
  List<Barang> _semuaBarang = [];
  String _kategori = Barang.kategoriList.first;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get kategori => _kategori;

  List<Barang> get barang =>
      _semuaBarang.where((b) => b.kategori == _kategori).toList();

  void pilihKategori(String kategori) {
    _kategori = kategori;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _semuaBarang = await _barangRepository.getBarang();
    } catch (e) {
      _error = 'Gagal memuat barang. Coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}