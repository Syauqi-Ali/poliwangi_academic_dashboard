import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'gudang_tugas.dart';

/// Server tiruan dalam proses. Gunakan data latihan saja.
///
/// Alamat `tugas.example` hanyalah skenario untuk `MockClient`, sehingga
/// praktik tidak memerlukan server sungguhan. Kontrak halaman:
/// `GET /tugas?halaman=1&batas=5` dijawab `{isi, halaman, batas, total}`.
class ServerLatihan {
  final bool wajibSesi;
  final GudangTugas _gudang;
  // Seperti server sungguhan, sesi dianggap hidup sampai dicabut.
  bool _sesiAktif = true;
  bool _gagalBerikut = false;

  ServerLatihan({this.wajibSesi = false, int tugasTambahan = 0})
    : _gudang = GudangTugas(tambahan: tugasTambahan);

  void akhiriSesi() => _sesiAktif = false;

  /// Membuat permintaan berikutnya dijawab 503, sekali saja.
  void gangguBerikut() => _gagalBerikut = true;

  http.Client buatClient() => MockClient(_layani);

  http.Response _balas(int status, [Object? data]) => http.Response(
    data == null ? '' : jsonEncode(data),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );

  Future<http.Response> _layani(http.Request request) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));

    if (request.method == 'POST' && request.url.path == '/login') {
      final akun = jsonDecode(request.body) as Map<String, dynamic>;
      if (akun['nama'] != 'mahasiswa' || akun['sandi'] != 'latihan') {
        return _balas(401);
      }
      _sesiAktif = true;
      return _balas(200, {'token': 'token-latihan'});
    }
    final tanpaSesi =
        !_sesiAktif ||
        request.headers['authorization'] != 'Bearer token-latihan';
    if (wajibSesi && tanpaSesi) return _balas(401);
    if (_gagalBerikut) {
      _gagalBerikut = false;
      return _balas(503);
    }
    return _tangani(request);
  }

  http.Response _tangani(http.Request request) {
    final path = request.url.pathSegments;
    if (path.isEmpty || path.first != 'tugas' || path.length > 2) {
      return _balas(404);
    }
    final id = path.length == 2 ? int.tryParse(path[1]) : null;
    if (path.length == 2 && (id == null || !_gudang.punya(id))) {
      return _balas(404);
    }
    final metode = request.method;
    if (metode == 'GET' && id == null) return _daftar(request.url);
    if (metode == 'DELETE' && id != null) {
      _gudang.hapus(id);
      return _balas(204);
    }
    if ((metode == 'POST' && id == null) || (metode == 'PUT' && id != null)) {
      // Validasi di server tetap perlu walau form sudah memeriksa judul.
      final data = jsonDecode(request.body) as Map<String, dynamic>;
      final hasil = _gudang.simpan(data, id);
      return hasil == null
          ? _balas(400)
          : _balas(id == null ? 201 : 200, hasil);
    }
    return _balas(405);
  }

  http.Response _daftar(Uri url) {
    final parameter = url.queryParameters;
    if (!parameter.containsKey('halaman')) return _balas(200, _gudang.semua());
    final halaman = int.tryParse(parameter['halaman']!);
    final batas = int.tryParse(parameter['batas'] ?? '');
    final isi = halaman == null || batas == null
        ? null
        : _gudang.halaman(halaman, batas);
    return isi == null ? _balas(400) : _balas(200, isi);
  }
}
