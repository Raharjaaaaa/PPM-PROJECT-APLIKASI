# LapakKampus

Aplikasi marketplace jual beli barang bekas antar mahasiswa di lingkungan kampus,
dibuat dengan Flutter menggunakan arsitektur berlapis (View, ViewModel, Repository, Service).

## Tema dan Alasan

Saya memilih tema jual beli barang bekas di kampus karena mahasiswa sering
butuh barang murah seperti buku, kipas, atau perabot kos, sementara kakak
tingkat sering punya barang yang sudah tidak terpakai. LapakKampus
mempertemukan keduanya dengan transaksi COD di area kampus.

> Ubah alasan di atas dengan kalimatmu sendiri (2-3 kalimat).

## Pemetaan Model

| Jenis data | Model | Penjelasan |
|---|---|---|
| Data utama | `Barang` | Barang yang dijual, dikelompokkan per kategori (Buku, Elektronik, Fashion, Perabot) |
| Data aksi | `JanjiCod` | Janji temu COD yang bisa dicentang selesai |
| Data informasi | `Kabar` | Info dan tips kampus untuk fitur buatan sendiri |

## Fitur Buatan Sendiri: Info & Tips Kampus

Halaman ini menampilkan daftar info dari `KabarRepository`, seperti tips COD
aman, peringatan penipuan, dan info bazar kampus. Ada saklar "Hanya yang
penting" untuk menyaring kabar yang bertanda penting. Halaman ini punya
`InfoKampusViewModel` sendiri (`isLoading`, `error`, `load()`) yang sudah diuji.

## Halaman Aplikasi

1. **Beranda**: barang dijual (bisa difilter kategori) dan daftar janji COD yang belum selesai.
2. **Barang**: daftar barang per kategori memakai `SegmentedButton` (4 segmen).
3. **Janji COD**: checklist memakai `CheckboxListTile`; item yang dicentang pindah ke bagian Selesai, dan badge pada tab ikut berubah.
4. **Info**: fitur buatan sendiri (Info & Tips Kampus).

## Arsitektur

```
lib/
├── main.dart
├── app.dart
├── config/dependencies.dart      # MultiProvider
├── domain/models/                # Barang, JanjiCod, Kabar
├── data/
│   ├── services/lapak_service.dart
│   └── repositories/             # Barang, JanjiCod (ChangeNotifier), Kabar
└── ui/
    ├── core/
    ├── shell/app_shell.dart      # NavigationBar + badge
    ├── home/
    ├── daftar_barang/
    ├── checklist_cod/
    └── info_kampus/
```

## Screenshot

### Setiap Tab

| Beranda | Barang | Janji COD | Info |
|---|---|---|---|
| ![Beranda]() | ![Barang](screenshots/barang.png) | ![Janji COD](screenshots/janji_cod.png) | ![Info](screenshots/info.png) |

### Beranda Sebelum dan Sesudah Item Dicentang

| Sebelum | Sesudah |
|---|---|
| ![Sebelum](screenshots/beranda_sebelum.png) | ![Sesudah](screenshots/beranda_sesudah.png) |

## Hasil `flutter test`

![Hasil flutter test](screenshots/flutter_test.png)

## Cara Menjalankan

```bash
flutter pub get
flutter test
flutter run
```