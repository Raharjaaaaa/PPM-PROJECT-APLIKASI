import 'package:flutter/foundation.dart';

import '../../data/repositories/janji_cod_repository.dart';
import '../../domain/models/janji_cod.dart';

class ChecklistCodViewModel extends ChangeNotifier {
  ChecklistCodViewModel({required JanjiCodRepository janjiRepository})
      : _janjiRepository = janjiRepository;

  final JanjiCodRepository _janjiRepository;

  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<JanjiCod> get belumSelesai => _janjiRepository.belumSelesai;
  List<JanjiCod> get selesai => _janjiRepository.selesai;

  void toggle(int id, bool value) => _janjiRepository.toggle(id, value);

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _janjiRepository.load();
    } catch (e) {
      _error = 'Gagal memuat janji COD. Coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}