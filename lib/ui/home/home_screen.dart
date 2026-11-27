import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/barang_repository.dart';
import '../../data/repositories/janji_cod_repository.dart';
import '../../domain/models/barang.dart';
import '../core/async_body.dart';
import '../core/barang_tile.dart';
import 'home_view_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _vm;
  late final JanjiCodRepository _janjiRepo;

  @override
  void initState() {
    super.initState();
    _janjiRepo = context.read<JanjiCodRepository>();
    _vm = HomeViewModel(
      barangRepository: context.read<BarangRepository>(),
      janjiRepository: _janjiRepo,
    )..load();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LapakKampus')),
      body: ListenableBuilder(
        listenable: Listenable.merge([_vm, _janjiRepo]),
        builder: (context, _) {
          return AsyncBody(
            isLoading: _vm.isLoading,
            error: _vm.error,
            onRetry: _vm.load,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Kategori',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final k in ['Semua', ...Barang.kategoriList])
                      ChoiceChip(
                        label: Text(k),
                        selected: _vm.kategori == k,
                        onSelected: (_) => _vm.pilihKategori(k),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Barang Dijual',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final b in _vm.barang) BarangTile(barang: b),
                const SizedBox(height: 16),
                Text(
                  'Janji COD Belum Selesai (${_vm.janjiBelumSelesai.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (_vm.janjiBelumSelesai.isEmpty)
                  const Text('Semua janji sudah selesai 🎉')
                else
                  for (final j in _vm.janjiBelumSelesai)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.handshake_outlined),
                        title: Text(j.barang),
                        subtitle: Text('${j.lokasi} • ${j.waktu}'),
                      ),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }
}