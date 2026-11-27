import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/janji_cod_repository.dart';
import '../checklist_cod/checklist_cod_screen.dart';
import '../daftar_barang/daftar_barang_screen.dart';
import '../home/home_screen.dart';
import '../info_kampus/info_kampus_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final janjiRepo = context.read<JanjiCodRepository>();

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          DaftarBarangScreen(),
          ChecklistCodScreen(),
          InfoKampusScreen(),
        ],
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: janjiRepo,
        builder: (context, _) {
          final jumlah = janjiRepo.jumlahBelumSelesai;
          return NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              const NavigationDestination(
                icon: Icon(Icons.storefront_outlined),
                selectedIcon: Icon(Icons.storefront),
                label: 'Barang',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: jumlah > 0,
                  label: Text('$jumlah'),
                  child: const Icon(Icons.checklist),
                ),
                label: 'Janji COD',
              ),
              const NavigationDestination(
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign),
                label: 'Info',
              ),
            ],
          );
        },
      ),
    );
  }
}