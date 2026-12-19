import 'dart:convert';

import '../model/halaman.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import 'galat_http.dart';
import 'repositori_tugas.dart';
import 'service_lokal.dart';

/// Dekorator cache: membungkus repositori lain tanpa mengubah kontraknya.
///
/// Aturan (rancangan kursus, bukan pola resmi Flutter): jaringan dahulu.
/// Setiap pembacaan halaman 1 yang berhasil disimpan bersama waktunya. Jika
/// sumber utama gagal karena gangguan (timeout, jaringan, atau 5xx), isi
/// cache dipakai selama umurnya belum melewati [ttl], dipotong sebanyak
/// `batas` yang diminta, dan hasilnya diberi penanda `dariCache`. Galat 4xx
/// seperti 401 tidak pernah ditutupi cache.
class RepositoriCache implements RepositoriTugas {
  static const kunci = 'cache_tugas_v1';

  final RepositoriTugas _dalam;
  final ServiceLokal _lokal;
  final Duration ttl;
  final DateTime Function() _sekarang;

  RepositoriCache(
    this._dalam,
    this._lokal, {
    this.ttl = const Duration(minutes: 10),
    DateTime Function()? sekarang,
  }) : _sekarang = sekarang ?? DateTime.now;

  @override
  Future<List<RekamanTugas>> baca() => _dalam.baca();

  @override
  Future<Halaman<RekamanTugas>> bacaHalaman(int halaman, int batas) async {
    try {
      final hasil = await _dalam.bacaHalaman(halaman, batas);
      if (halaman == 1) await _simpan(hasil);
      return hasil;
    } catch (galat) {
      if (halaman != 1 || (galat is GalatHttp && galat.status < 500)) rethrow;
      final cache = await _bacaCache(batas);
      if (cache == null) rethrow;
      return cache;
    }
  }

  Future<void> _simpan(Halaman<RekamanTugas> h) => _lokal.tulis(
    kunci,
    jsonEncode({
      'waktu': _sekarang().toIso8601String(),
      'adaLagi': h.adaLagi,
      'isi': [for (final r in h.isi) r.keJson()],
    }),
  );

  Future<Halaman<RekamanTugas>?> _bacaCache(int batas) async {
    final teks = await _lokal.baca(kunci);
    if (teks == null) return null;
    final data = jsonDecode(teks) as Map<String, dynamic>;
    final waktu = DateTime.parse(data['waktu'] as String);
    if (_sekarang().difference(waktu) > ttl) return null;
    final isi = dekodeDaftar(jsonEncode(data['isi']));
    // Cache bisa lebih panjang dari yang diminta (halaman terbuka dibaca
    // ulang sekaligus). Pemotongan menjaga pemuatan halaman berikutnya
    // tidak mengulang item yang sudah ada.
    return Halaman(
      isi.take(batas).toList(),
      adaLagi: (data['adaLagi'] as bool) || isi.length > batas,
      dariCache: waktu,
    );
  }

  // Setelah perubahan berhasil, cache lama tidak lagi benar.
  Future<void> _ubahLalu(Future<void> Function() aksi) async {
    await aksi();
    await _lokal.hapus(kunci);
  }

  @override
  Future<void> tambah(Tugas tugas) => _ubahLalu(() => _dalam.tambah(tugas));

  @override
  Future<void> ubah(RekamanTugas rekaman) =>
      _ubahLalu(() => _dalam.ubah(rekaman));

  @override
  Future<void> hapus(int id) => _ubahLalu(() => _dalam.hapus(id));
}
