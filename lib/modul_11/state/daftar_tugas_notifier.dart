import 'package:flutter/foundation.dart';

import '../data/simulasi_tugas.dart';
import '../model/tugas.dart';

/// State daftar tugas yang dipakai bersama beberapa layar.
///
/// Layar mendengarkan lewat `ListenableBuilder`; setiap perubahan diakhiri
/// dengan `notifyListeners()`.
class DaftarTugasNotifier extends ChangeNotifier {
  final Future<List<Tugas>> Function(Skenario) _ambil;

  bool _ditutup = false;
  bool _memuat = false;
  bool _gagal = false;
  List<Tugas> _daftar = const [];
  List<Tugas>? _daftarKerja;

  DaftarTugasNotifier(this._ambil);

  bool get memuat => _memuat;
  bool get gagal => _gagal;
  List<Tugas> get daftar => _daftar;

  Future<void> muat(Skenario skenario) async {
    if (_memuat || _ditutup) return;
    _memuat = true;
    _gagal = false;
    notifyListeners();
    try {
      final hasil = await _ambil(skenario);
      // Notifier bisa sudah dibuang selama menunggu data.
      if (_ditutup) return;
      if (skenario == Skenario.berhasil) {
        _daftar = _daftarKerja ??= List.unmodifiable(hasil);
      } else {
        _daftar = List.unmodifiable(hasil);
      }
    } catch (_) {
      if (!_ditutup) _gagal = true;
    } finally {
      if (!_ditutup) {
        _memuat = false;
        notifyListeners();
      }
    }
  }

  void tambah(Tugas tugas) {
    _perbaruiDaftar([...?_daftarKerja, tugas]);
  }

  void ubah(int index) {
    _perbaruiDaftar([
      for (final (i, tugas) in _daftar.indexed)
        if (i == index) tugas.ubahStatus() else tugas,
    ]);
  }

  void _perbaruiDaftar(List<Tugas> tugas) {
    _daftar = _daftarKerja = List.unmodifiable(tugas);
    notifyListeners();
  }

  @override
  void dispose() {
    _ditutup = true;
    super.dispose();
  }
}
