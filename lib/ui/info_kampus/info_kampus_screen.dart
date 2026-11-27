import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/kabar_repository.dart';
import '../core/async_body.dart';
import 'info_kampus_view_model.dart';

class InfoKampusScreen extends StatefulWidget {
  const InfoKampusScreen({super.key});

  @override
  State<InfoKampusScreen> createState() => _InfoKampusScreenState();
}

class _InfoKampusScreenState extends State<InfoKampusScreen> {
  late final InfoKampusViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = InfoKampusViewModel(
      kabarRepository: context.read<KabarRepository>(),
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
      appBar: AppBar(title: const Text('Info & Tips Kampus')),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          return AsyncBody(
            isLoading: _vm.isLoading,
            error: _vm.error,
            onRetry: _vm.load,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Hanya yang penting'),
                  value: _vm.hanyaPenting,
                  onChanged: _vm.setHanyaPenting,
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      for (final k in _vm.kabar)
                        Card(
                          child: ListTile(
                            leading: Icon(
                              k.penting
                                  ? Icons.warning_amber_rounded
                                  : Icons.info_outline,
                              color: k.penting ? Colors.orange : null,
                            ),
                            title: Text(k.judul),
                            subtitle: Text('${k.isi}\n${k.tanggal}'),
                            isThreeLine: true,
                          ),
                        ),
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