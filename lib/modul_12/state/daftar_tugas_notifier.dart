import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';

/// State daftar tugas yang membaca dan mengubah data lewat [RepositoriTugas].
///
/// Sejak pertemuan 12 notifier ini bekerja di atas kontrak CRUD. Layar hanya
/// mendengarkan perubahan dan memanggil metode aksi di bawah.
class DaftarTugasNotifier extends ChangeNotifier {
  final RepositoriTugas _repositori;

  bool _ditutup = false;
  bool _sibuk = false;
  String? _pesan;
  List<RekamanTugas> _daftar = const [];

  DaftarTugasNotifier(this._repositori);

  List<RekamanTugas> get daftar => _daftar;
  bool get sibuk => _sibuk;
  String? get pesan => _pesan;

  Future<void> muat() => _jalankan();

  Future<void> tambah(Tugas tugas) =>
      _jalankan(() => _repositori.tambah(tugas));

  Future<void> ubah(RekamanTugas rekaman) =>
      _jalankan(() => _repositori.ubah(rekaman));

  Future<void> hapus(int id) => _jalankan(() => _repositori.hapus(id));

  // Satu pintu untuk semua operasi: jalankan aksi (jika ada), lalu baca
  // ulang daftar dari repositori agar state selalu cocok dengan sumbernya.
  Future<void> _jalankan([Future<void> Function()? aksi]) async {
    if (_sibuk || _ditutup) return;
    _sibuk = true;
    _pesan = null;
    notifyListeners();
    try {
      if (aksi != null) await aksi();
      final hasil = await _repositori.baca();
      // Notifier bisa sudah dibuang selama menunggu data.
      if (!_ditutup) _daftar = hasil;
    } catch (galat) {
      if (!_ditutup) _pesan = galat.toString();
    } finally {
      if (!_ditutup) {
        _sibuk = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _ditutup = true;
    super.dispose();
  }
}
