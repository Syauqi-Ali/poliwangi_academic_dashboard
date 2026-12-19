import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';

/// Kontrak data tugas. Memperluas kontrak baca pertemuan 11 menjadi
/// baca, tambah, ubah, dan hapus.
abstract interface class RepositoriTugas {
  Future<List<RekamanTugas>> baca();
  Future<void> tambah(Tugas tugas);
  Future<void> ubah(RekamanTugas rekaman);
  Future<void> hapus(int id);
}
