import 'package:flutter/foundation.dart';

import '../../data/repositories/kabar_repository.dart';
import '../../domain/models/kabar.dart';

class InfoKampusViewModel extends ChangeNotifier {
  InfoKampusViewModel({required KabarRepository kabarRepository})
      : _kabarRepository = kabarRepository;

  final KabarRepository _kabarRepository;

  bool _isLoading = false;
  String? _error;
  List<Kabar> _semuaKabar = [];
  bool _hanyaPenting = false;

  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hanyaPenting => _hanyaPenting;

  List<Kabar> get kabar =>
      _hanyaPenting ? _semuaKabar.where((k) => k.penting).toList() : _semuaKabar;

  void setHanyaPenting(bool value) {
    _hanyaPenting = value;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _semuaKabar = await _kabarRepository.getKabar();
    } catch (e) {
      _error = 'Gagal memuat info. Coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}