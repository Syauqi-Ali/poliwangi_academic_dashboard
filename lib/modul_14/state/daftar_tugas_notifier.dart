import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/halaman.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';

/// State daftar tugas yang membaca dan mengubah data lewat [RepositoriTugas].
///
/// Sejak pertemuan 13 daftar dimuat per halaman: [muat] memulai dari
/// halaman 1, [muatLagi] menambahkan halaman berikutnya.
class DaftarTugasNotifier extends ChangeNotifier {
  final RepositoriTugas _repositori;
  final int batas;

  bool _ditutup = false;
  bool _sibuk = false;
  bool _memuatLagi = false;
  bool _adaLagi = false;
  int _halaman = 1; // jumlah halaman yang sudah dimuat
  String? _pesan;
  String? _pesanHalaman;
  DateTime? _dataLamaSejak;
  List<RekamanTugas> _daftar = const [];

  DaftarTugasNotifier(this._repositori, {this.batas = 5});

  List<RekamanTugas> get daftar => _daftar;
  bool get sibuk => _sibuk;
  bool get memuatLagi => _memuatLagi;
  bool get adaLagi => _adaLagi;
  String? get pesan => _pesan;
  String? get pesanHalaman => _pesanHalaman;

  /// Waktu cache jika daftar yang tampil adalah data lama; `null` jika segar.
  DateTime? get dataLamaSejak => _dataLamaSejak;

  Future<void> muat() => _jalankan(ulang: true);

  Future<void> tambah(Tugas tugas) =>
      _jalankan(aksi: () => _repositori.tambah(tugas));

  Future<void> ubah(RekamanTugas rekaman) =>
      _jalankan(aksi: () => _repositori.ubah(rekaman));

  Future<void> hapus(int id) => _jalankan(aksi: () => _repositori.hapus(id));

  Future<void> muatLagi() async {
    if (_sibuk || _ditutup || !_adaLagi) return;
    _sibuk = _memuatLagi = true;
    _pesanHalaman = null;
    notifyListeners();
    try {
      final hasil = await _repositori.bacaHalaman(_halaman + 1, batas);
      if (!_ditutup) {
        _halaman++;
        _daftar = [..._daftar, ...hasil.isi];
        _adaLagi = hasil.adaLagi;
      }
    } catch (galat) {
      if (!_ditutup) _pesanHalaman = galat.toString();
    } finally {
      if (!_ditutup) {
        _sibuk = _memuatLagi = false;
        notifyListeners();
      }
    }
  }

  // Satu pintu untuk operasi lain: jalankan aksi (jika ada), lalu baca ulang
  // semua halaman yang sudah terbuka dengan satu permintaan.
  Future<void> _jalankan({
    Future<void> Function()? aksi,
    bool ulang = false,
  }) async {
    if (_sibuk || _ditutup) return;
    _sibuk = true;
    _pesan = null;
    notifyListeners();
    try {
      final halamanTarget = ulang ? 1 : _halaman;
      if (aksi != null) await aksi();
      final Halaman<RekamanTugas> hasil = await _repositori.bacaHalaman(
        1,
        halamanTarget * batas,
      );
      // Notifier bisa sudah dibuang selama menunggu data.
      if (!_ditutup) {
        _halaman = halamanTarget;
        _daftar = hasil.isi;
        _adaLagi = hasil.adaLagi;
        _dataLamaSejak = hasil.dariCache;
      }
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
