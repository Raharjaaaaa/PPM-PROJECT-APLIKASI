import 'package:flutter/foundation.dart';

import '../../domain/models/janji_cod.dart';
import '../services/lapak_service.dart';

/// ChangeNotifier supaya Beranda dan badge tab ikut berubah saat dicentang.
class JanjiCodRepository extends ChangeNotifier {
  JanjiCodRepository(this._service);

  final LapakService _service;

  List<JanjiCod> _items = [];
  bool _loaded = false;

  List<JanjiCod> get belumSelesai =>
      _items.where((e) => !e.selesai).toList();
  List<JanjiCod> get selesai => _items.where((e) => e.selesai).toList();
  int get jumlahBelumSelesai => belumSelesai.length;

  Future<void> load() async {
    if (_loaded) return;
    final raw = await _service.fetchJanji();
    _items = raw.map(JanjiCod.fromJson).toList();
    _loaded = true;
    notifyListeners();
  }

  void toggle(int id, bool value) {
    _items = [
      for (final item in _items)
        if (item.id == id) item.copyWith(selesai: value) else item,
    ];
    notifyListeners();
  }
}