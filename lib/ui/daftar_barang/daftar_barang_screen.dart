import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/barang_repository.dart';
import '../../domain/models/barang.dart';
import '../core/async_body.dart';
import '../core/barang_tile.dart';
import 'daftar_barang_view_model.dart';

class DaftarBarangScreen extends StatefulWidget {
  const DaftarBarangScreen({super.key});

  @override
  State<DaftarBarangScreen> createState() => _DaftarBarangScreenState();
}

class _DaftarBarangScreenState extends State<DaftarBarangScreen> {
  late final DaftarBarangViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = DaftarBarangViewModel(
      barangRepository: context.read<BarangRepository>(),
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
      appBar: AppBar(title: const Text('Barang per Kategori')),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          return AsyncBody(
            isLoading: _vm.isLoading,
            error: _vm.error,
            onRetry: _vm.load,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      showSelectedIcon: false,
                      segments: [
                        for (final k in Barang.kategoriList)
                          ButtonSegment(value: k, label: Text(k)),
                      ],
                      selected: {_vm.kategori},
                      onSelectionChanged: (s) => _vm.pilihKategori(s.first),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      for (final b in _vm.barang) BarangTile(barang: b),
                    ],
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