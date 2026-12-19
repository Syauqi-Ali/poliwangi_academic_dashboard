import 'dart:convert';

import 'package:http/http.dart' as http;

import 'galat_http.dart';
import 'tugas_dto.dart';

/// Service API: membungkus permintaan HTTP dan JSON, mengembalikan DTO.
/// Tanpa state tugas dan tanpa mengenal model domain.
class ServiceTugasApi {
  static const _basis = 'https://tugas.example';

  final http.Client _client;
  final String? token;

  /// Dipanggil ketika server menjawab 401, supaya sesi dapat dibersihkan.
  final void Function()? sesiDitolak;

  ServiceTugasApi(this._client, {this.token, this.sesiDitolak});

  Map<String, String> get _header => {
    'content-type': 'application/json',
    if (token != null) 'authorization': 'Bearer $token',
  };

  // Semua permintaan lewat sini: batas waktu, penanganan 401, dan
  // pemeriksaan status yang diharapkan.
  Future<http.Response> _cek(Future<http.Response> req, int target) async {
    final respons = await req.timeout(const Duration(seconds: 5));
    if (respons.statusCode == 401) sesiDitolak?.call();
    if (respons.statusCode != target) throw GalatHttp(respons.statusCode);
    return respons;
  }

  Future<String> masuk(String nama, String sandi) async {
    final respons = await _cek(
      _client.post(
        Uri.parse('$_basis/login'),
        headers: _header,
        body: jsonEncode({'nama': nama, 'sandi': sandi}),
      ),
      200,
    );
    return (jsonDecode(respons.body) as Map<String, dynamic>)['token']
        as String;
  }

  Future<List<TugasDto>> daftar() async {
    final respons = await _cek(
      _client.get(Uri.parse('$_basis/tugas'), headers: _header),
      200,
    );
    return [
      for (final e in jsonDecode(respons.body) as List<dynamic>)
        TugasDto.dariJson(e as Map<String, dynamic>),
    ];
  }

  Future<HalamanDto> halaman(int halaman, int batas) async {
    final alamat = '$_basis/tugas?halaman=$halaman&batas=$batas';
    final respons = await _cek(
      _client.get(Uri.parse(alamat), headers: _header),
      200,
    );
    return HalamanDto.dariJson(jsonDecode(respons.body));
  }

  Future<void> buat(TugasDto dto) async {
    await _cek(
      _client.post(
        Uri.parse('$_basis/tugas'),
        headers: _header,
        body: jsonEncode(dto.keJson()),
      ),
      201,
    );
  }

  Future<void> perbarui(TugasDto dto) async {
    await _cek(
      _client.put(
        Uri.parse('$_basis/tugas/${dto.id}'),
        headers: _header,
        body: jsonEncode(dto.keJson()),
      ),
      200,
    );
  }

  Future<void> hapus(int id) async {
    await _cek(
      _client.delete(Uri.parse('$_basis/tugas/$id'), headers: _header),
      204,
    );
  }
}
