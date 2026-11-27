import '../../domain/models/barang.dart';
import '../services/lapak_service.dart';

class BarangRepository {
  BarangRepository(this._service);

  final LapakService _service;

  Future<List<Barang>> getBarang() async {
    final raw = await _service.fetchBarang();
    return raw.map(Barang.fromJson).toList();
  }
}