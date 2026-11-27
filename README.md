<img width="1209" height="2553" alt="Screenshot_20261127_185101" src="https://github.com/user-attachments/assets/0496dd46-6b01-42f7-9cf3-22b0cc23a66f" /># LapakKampus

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
| ![Beranda](<img width="1209" height="2553" alt="Screenshot_20261127_185101" src="https://github.com/user-attachments/assets/c14c79fe-1872-4d84-a698-658b84556185" />
) | ![Barang](<img width="1209" height="2553" alt="Screenshot_20261127_185159" src="https://github.com/user-attachments/assets/43624834-9a15-4d9e-a740-efa1cda43705" />
) | ![Janji COD](<img width="1209" height="2553" alt="Screenshot_20261127_185206" src="https://github.com/user-attachments/assets/3f6f42b7-b4a4-44ac-b4e7-ecd2df62970c" />
) | ![Info](<img width="1209" height="2553" alt="Screenshot_20261127_185215" src="https://github.com/user-attachments/assets/26ccdc67-f4ee-4198-a99e-cbbc3b0de10c" />
) |

### Beranda Sebelum dan Sesudah Item Dicentang

| Sebelum | Sesudah |
|---|---|
| ![Sebelum](<img width="1209" height="2553" alt="Screenshot_20261127_185237" src="https://github.com/user-attachments/assets/9dec51a6-ad6b-46a3-a1f4-e5400478a3c0" />
) | ![Sesudah](<img width="1209" height="2553" alt="Screenshot_20261127_185249" src="https://github.com/user-attachments/assets/5d6844f9-10e9-413a-bcde-2d2c034c57e6" />
) |

## Hasil `flutter test`

![Hasil flutter test](<img width="1272" height="353" alt="Screenshot 2026-11-27 190109" src="https://github.com/user-attachments/assets/476cc9de-a4d7-46d1-a9a1-0309d4a91929" />
)

## Cara Menjalankan

```bash
flutter pub get
flutter test
flutter run
```
