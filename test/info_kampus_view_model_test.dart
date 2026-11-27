import 'package:flutter_test/flutter_test.dart';
import 'package:lapak_kampus/data/repositories/kabar_repository.dart';
import 'package:lapak_kampus/data/services/lapak_service.dart';
import 'package:lapak_kampus/ui/info_kampus/info_kampus_view_model.dart';

class FakeLapakService extends LapakService {
  FakeLapakService({this.gagal = false});

  final bool gagal;

  @override
  Future<List<Map<String, dynamic>>> fetchKabar() async {
    if (gagal) throw Exception('server error');
    return [
      {'id': 1, 'judul': 'A', 'isi': 'isi A', 'tanggal': '1 Des 2026', 'penting': true},
      {'id': 2, 'judul': 'B', 'isi': 'isi B', 'tanggal': '2 Des 2026', 'penting': false},
      {'id': 3, 'judul': 'C', 'isi': 'isi C', 'tanggal': '3 Des 2026', 'penting': false},
    ];
  }
}

void main() {
  group('InfoKampusViewModel', () {
    test('load() mengisi data dan isLoading kembali false', () async {
      final vm = InfoKampusViewModel(
        kabarRepository: KabarRepository(FakeLapakService()),
      );

      final future = vm.load();
      expect(vm.isLoading, true);
      await future;

      expect(vm.isLoading, false);
      expect(vm.error, isNull);
      expect(vm.kabar.length, 3);
    });

    test('filter hanya penting menyisakan kabar penting', () async {
      final vm = InfoKampusViewModel(
        kabarRepository: KabarRepository(FakeLapakService()),
      );
      await vm.load();

      vm.setHanyaPenting(true);

      expect(vm.kabar.length, 1);
      expect(vm.kabar.first.judul, 'A');
    });

    test('load() gagal mengisi error', () async {
      final vm = InfoKampusViewModel(
        kabarRepository: KabarRepository(FakeLapakService(gagal: true)),
      );

      await vm.load();

      expect(vm.isLoading, false);
      expect(vm.error, isNotNull);
      expect(vm.kabar, isEmpty);
    });
  });
}