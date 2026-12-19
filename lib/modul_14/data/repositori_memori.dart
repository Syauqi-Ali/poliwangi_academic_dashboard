import '../model/halaman.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import 'repositori_tugas.dart';
import 'tugas_contoh.dart';

/// Implementasi dalam memori: data hilang saat aplikasi ditutup.
class RepositoriMemori implements RepositoriTugas {
  final List<RekamanTugas> _daftar = [
    for (final (i, tugas) in tugasContoh.indexed) RekamanTugas(i + 1, tugas),
  ];

  @override
  Future<List<RekamanTugas>> baca() async => List.of(_daftar);

  @override
  Future<Halaman<RekamanTugas>> bacaHalaman(int halaman, int batas) async =>
      potongHalaman(_daftar, halaman, batas);

  @override
  Future<void> tambah(Tugas tugas) async {
    final id = _daftar.fold(0, (maks, r) => r.id > maks ? r.id : maks) + 1;
    _daftar.add(RekamanTugas(id, tugas));
  }

  @override
  Future<void> ubah(RekamanTugas rekaman) async {
    final posisi = _daftar.indexWhere((lama) => lama.id == rekaman.id);
    if (posisi >= 0) _daftar[posisi] = rekaman;
  }

  @override
  Future<void> hapus(int id) async {
    _daftar.removeWhere((rekaman) => rekaman.id == id);
  }
}
