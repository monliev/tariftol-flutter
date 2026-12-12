# TarifTol.id (Flutter Android & iOS)

Aplikasi kalkulator tarif tol resmi BPJT lintas ruas untuk Android dan iOS (`id.my.monliev.tariftol`), dirancang 100% offline-first dengan sinkronisasi data OTA.

## Fitur Utama
- **Perhitungan Lintas Ruas Otomatis:** Port penuh engine graf Dijkstra (`TollGraph`) mencakup Trans Jawa, Jabodetabek, Jawa Barat, Jawa Timur, Trans Sumatera, Bali, Kalimantan, dan Sulawesi.
- **Skema Jalur Tol Vektor Offline:** Visualisasi koridor jalan tol berbasis `CustomPainter` dengan dukungan pinch-zoom serta linimasa jarak kilometer tiap ruas.
- **Gerbang Terdekat (GPS):** Deteksi gerbang asal terdekat menggunakan rumus Haversine dari koordinat perangkat.
- **Mode Sekali Jalan (1x) & Pulang-Pergi (2x):** Pilihan golongan kendaraan Gol I sampai Gol V serta fitur bagikan rincian perjalanan.
- **Update Tarif OTA:** Memperbarui dataset otomatis dari repositori data pusat [cek-tarif-tol](https://github.com/monliev/cek-tarif-tol).

## Perintah Pengembangan

```bash
# Pasang dependensi
flutter pub get

# Sinkronkan dataset terbaru (dari ../cek-tarif-tol atau GitHub Pages)
dart run tool/sync_network_data.dart

# Analisis statis & jalankan seluruh unit + widget test
flutter analyze
flutter test

# Build APK Release ARM64
flutter build apk --release --target-platform android-arm64
```

## Konfigurasi AdMob Produksi
Secara default build memakai ID pengujian resmi Google AdMob. Saat merilis ke Play Store atau App Store, berikan ID unit produksi melalui environment/`--dart-define`:
- Environment Gradle Android: `ADMOB_APP_ID`
- Dart defines: `ADMOB_ANDROID_BANNER`, `ADMOB_ANDROID_INTERSTITIAL`, `ADMOB_ANDROID_APP_OPEN`, `ADMOB_ANDROID_REWARDED` (serta varian `ADMOB_IOS_*` untuk iOS).
