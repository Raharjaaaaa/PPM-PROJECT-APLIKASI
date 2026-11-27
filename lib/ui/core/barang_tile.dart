import 'package:flutter/material.dart';

import '../../domain/models/barang.dart';
import 'format.dart';

class BarangTile extends StatelessWidget {
  const BarangTile({super.key, required this.barang});

  final Barang barang;

  IconData get _icon => switch (barang.kategori) {
    'Buku' => Icons.menu_book,
    'Elektronik' => Icons.devices,
    'Fashion' => Icons.checkroom,
    _ => Icons.chair,
  };

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(_icon)),
        title: Text(barang.nama),
        subtitle: Text(
          '${barang.kondisi} • ${barang.penjual} (${barang.fakultas})',
        ),
        trailing: Text(
          rupiah(barang.harga),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}