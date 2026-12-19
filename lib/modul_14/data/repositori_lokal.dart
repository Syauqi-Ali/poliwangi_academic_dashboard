import 'dart:convert';

import '../model/halaman.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import 'repositori_tugas.dart';
import 'service_lokal.dart';
import 'tugas_contoh.dart';

/// Menyimpan seluruh daftar sebagai satu teks JSON lewat [ServiceLokal].
/// Repositori memegang format (JSON) dan aturan ID; service hanya tahu teks.
class RepositoriLokal implements RepositoriTugas {
  static const kunci = 'tugas_kuliah_v1';

  final ServiceLokal _service;

  RepositoriLokal(this._service);

  @override
  Future<List<RekamanTugas>> baca() async {
    final data = await _service.baca(kunci);
    // Kunci belum terbentuk: instalasi bersih, kembalikan data awal.
    if (data == null) {
      return [
        for (final (i, tugas) in tugasContoh.indexed)
          RekamanTugas(i + 1, tugas),
      ];
    }
    return dekodeDaftar(data);
  }

  @override
  Future<Halaman<RekamanTugas>> bacaHalaman(int halaman, int batas) async =>
      potongHalaman(await baca(), halaman, batas);

  Future<void> _simpan(List<RekamanTugas> daftar) => _service.tulis(
    kunci,
    jsonEncode([for (final rekaman in daftar) rekaman.keJson()]),
  );

  @override
  Future<void> tambah(Tugas tugas) async {
    final daftar = await baca();
    final id = daftar.fold(0, (maks, r) => r.id > maks ? r.id : maks) + 1;
    await _simpan([...daftar, RekamanTugas(id, tugas)]);
  }

  @override
  Future<void> ubah(RekamanTugas rekaman) async {
    final daftar = await baca();
    await _simpan([
      for (final lama in daftar)
        if (lama.id == rekaman.id) rekaman else lama,
    ]);
  }

  @override
  Future<void> hapus(int id) async {
    final daftar = await baca();
    await _simpan([
      for (final rekaman in daftar)
        if (rekaman.id != id) rekaman,
    ]);
  }
}
