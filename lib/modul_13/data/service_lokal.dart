import 'package:shared_preferences/shared_preferences.dart';

/// Service penyimpanan lokal: pembungkus teks kunci-nilai tanpa state dan
/// tanpa mengenal model. Data di sini tidak dijamin sampai ke disk dan tidak
/// dirancang untuk data kritis (README paket), sehingga rahasia tidak boleh
/// disimpan lewat service ini.
abstract interface class ServiceLokal {
  Future<String?> baca(String kunci);
  Future<void> tulis(String kunci, String nilai);
  Future<void> hapus(String kunci);
}

/// Implementasi nyata memakai `SharedPreferencesAsync`, API yang dianjurkan
/// README paket untuk pengguna baru. Tanpa cache, selalu membaca platform.
class ServiceLokalPreferensi implements ServiceLokal {
  final SharedPreferencesAsync _preferensi;

  ServiceLokalPreferensi([SharedPreferencesAsync? preferensi])
    : _preferensi = preferensi ?? SharedPreferencesAsync();

  @override
  Future<String?> baca(String kunci) => _preferensi.getString(kunci);

  @override
  Future<void> tulis(String kunci, String nilai) =>
      _preferensi.setString(kunci, nilai);

  @override
  Future<void> hapus(String kunci) => _preferensi.remove(kunci);
}
