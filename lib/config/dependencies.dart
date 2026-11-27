import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/barang_repository.dart';
import '../data/repositories/janji_cod_repository.dart';
import '../data/repositories/kabar_repository.dart';
import '../data/services/lapak_service.dart';

List<SingleChildWidget> get providers => [
  Provider<LapakService>(create: (_) => LapakService()),
  Provider<BarangRepository>(
    create: (context) => BarangRepository(context.read<LapakService>()),
  ),
  ChangeNotifierProvider<JanjiCodRepository>(
    create: (context) => JanjiCodRepository(context.read<LapakService>()),
  ),
  Provider<KabarRepository>(
    create: (context) => KabarRepository(context.read<LapakService>()),
  ),
];