import 'package:flutter/foundation.dart';

import '../../data/repositories/barang_repository.dart';
import '../../data/repositories/janji_cod_repository.dart';
import '../../domain/models/barang.dart';
import '../../domain/models/janji_cod.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({
    required BarangRepository barangRepository,
    required JanjiCodRepository janjiRepository,
  })  : _barangRepository = barangRepository,
        _janjiRepository = janjiRepository;

  final BarangRepository _barangRepository;
  final JanjiCodRepository _janjiRepository;

  bool _isLoading = false;
  String? _error;
  List<Barang> _semuaBarang = [];
  String _kategori = 'Semua';

  bool get isLoading => _isLoading;
  String? get error => _error;
  String get kategori => _kategori;

  List<Barang> get barang => _kategori == 'Semua'
      ? _semuaBarang
      : _semuaBarang.where((b) => b.kategori == _kategori).toList();

  List<JanjiCod> get janjiBelumSelesai => _janjiRepository.belumSelesai;

  void pilihKategori(String kategori) {
    _kategori = kategori;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final barangFuture = _barangRepository.getBarang();
      final janjiFuture = _janjiRepository.load();
      _semuaBarang = await barangFuture;
      await janjiFuture;
    } catch (e) {
      _error = 'Gagal memuat data. Coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}