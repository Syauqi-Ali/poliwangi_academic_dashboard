import 'package:flutter/foundation.dart';

import '../data/service_aman.dart';

/// State sesi: memulihkan sesi, belum masuk, sedang memeriksa, atau sudah
/// punya token.
///
/// Token disimpan di [ServiceAman] (Keychain atau Keystore), bukan di
/// `shared_preferences`, sehingga sesi pulih saat aplikasi dibuka kembali.
class SesiNotifier extends ChangeNotifier {
  static const kunciToken = 'token_sesi';

  final Future<String> Function(String nama, String sandi) _masukKeServer;
  final VoidCallback _akhiriDiServer;
  final ServiceAman _aman;

  bool _ditutup = false;
  bool _memulihkan = true;
  bool _memuat = false;
  String? _token;
  String? _pesan;

  SesiNotifier(this._masukKeServer, this._akhiriDiServer, this._aman);

  bool get memulihkan => _memulihkan;
  bool get memuat => _memuat;
  String? get token => _token;
  String? get pesan => _pesan;

  /// Membaca token tersimpan saat aplikasi dibuka. Token ini belum tentu
  /// masih berlaku: server yang memutuskan lewat 401 pada permintaan pertama.
  Future<void> pulihkan() async {
    try {
      final tersimpan = await _aman.baca(kunciToken);
      if (!_ditutup) _token = tersimpan;
    } catch (_) {
      // Penyimpanan tidak terbaca: perlakukan sebagai belum masuk.
    } finally {
      if (!_ditutup) {
        _memulihkan = false;
        notifyListeners();
      }
    }
  }

  Future<void> masuk(String nama, String sandi) async {
    _memuat = true;
    _pesan = null;
    notifyListeners();
    try {
      final token = await _masukKeServer(nama, sandi);
      if (_ditutup) return;
      _token = token;
      await _aman.tulis(kunciToken, token);
    } catch (_) {
      if (!_ditutup && _token == null) {
        _pesan = 'Login gagal. Periksa akun latihan.';
      }
    } finally {
      if (!_ditutup) {
        _memuat = false;
        notifyListeners();
      }
    }
  }

  /// Membersihkan sesi, baik karena keluar maupun karena server menjawab 401.
  /// Token ikut dihapus dari penyimpanan aman.
  Future<void> akhiri(String pesan) async {
    if (_ditutup) return;
    _akhiriDiServer();
    _token = null;
    _pesan = pesan;
    notifyListeners();
    try {
      await _aman.hapus(kunciToken);
    } catch (_) {
      // Token di memori sudah dibuang. Jika penghapusan gagal, token tetap ada
      // di perangkat dan sesi dapat pulih; tidak ada percobaan ulang.
    }
  }

  @override
  void dispose() {
    _ditutup = true;
    super.dispose();
  }
}
