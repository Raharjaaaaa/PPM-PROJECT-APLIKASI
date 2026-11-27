import '../../domain/models/kabar.dart';
import '../services/lapak_service.dart';

class KabarRepository {
  KabarRepository(this._service);

  final LapakService _service;

  Future<List<Kabar>> getKabar() async {
    final raw = await _service.fetchKabar();
    return raw.map(Kabar.fromJson).toList();
  }
}