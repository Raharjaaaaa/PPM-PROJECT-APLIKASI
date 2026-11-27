import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/janji_cod_repository.dart';
import '../../domain/models/janji_cod.dart';
import '../core/async_body.dart';
import 'checklist_cod_view_model.dart';

class ChecklistCodScreen extends StatefulWidget {
  const ChecklistCodScreen({super.key});

  @override
  State<ChecklistCodScreen> createState() => _ChecklistCodScreenState();
}

class _ChecklistCodScreenState extends State<ChecklistCodScreen> {
  late final ChecklistCodViewModel _vm;
  late final JanjiCodRepository _janjiRepo;

  @override
  void initState() {
    super.initState();
    _janjiRepo = context.read<JanjiCodRepository>();
    _vm = ChecklistCodViewModel(janjiRepository: _janjiRepo)..load();
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  Widget _tile(JanjiCod item) {
    return CheckboxListTile(
      value: item.selesai,
      onChanged: (v) => _vm.toggle(item.id, v ?? false),
      title: Text(
        item.barang,
        style: TextStyle(
          decoration: item.selesai ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text('${item.lokasi} • ${item.waktu}'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Janji COD')),
      body: ListenableBuilder(
        listenable: Listenable.merge([_vm, _janjiRepo]),
        builder: (context, _) {
          return AsyncBody(
            isLoading: _vm.isLoading,
            error: _vm.error,
            onRetry: _vm.load,
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                  child: Text('Belum Selesai',
                      style: Theme.of(context).textTheme.titleMedium),
                ),
                for (final j in _vm.belumSelesai) _tile(j),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Text('Selesai',
                      style: Theme.of(context).textTheme.titleMedium),
                ),
                for (final j in _vm.selesai) _tile(j),
              ],
            ),
          );
        },
      ),
    );
  }
}