import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/galat_http.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/repositori_api.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/repositori_cache.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/server_latihan.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/service_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/service_tugas_api.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/tugas_dto.dart';
import 'package:poliwangi_academic_dashboard/modul_14/model/tugas.dart';

import 'palsu.dart';

Matcher galatStatus(int status) =>
    throwsA(isA<GalatHttp>().having((e) => e.status, 'status', status));

void main() {
  test('DTO dipetakan ke rekaman domain dan kembali', () {
    final dto = TugasDto.dariJson({
      'id': 7,
      'judul': 'Kerjakan laporan',
      'selesai': true,
      'lampiran': null,
    });
    final rekaman = dto.keRekaman();
    expect(rekaman.id, 7);
    expect(rekaman.tugas.selesai, isTrue);
    expect(TugasDto.dariRekaman(rekaman).keJson().containsKey('id'), isFalse);
  });

  group('ServiceTugasApi dan RepositoriApi', () {
    late ServerLatihan server;
    late RepositoriApi repo;

    setUp(() {
      server = ServerLatihan(tugasTambahan: 10);
      final client = server.buatClient();
      addTearDown(client.close);
      repo = RepositoriApi(ServiceTugasApi(client));
    });

    test('halaman memuat batas item dan penanda adaLagi', () async {
      final satu = await repo.bacaHalaman(1, 5);
      expect(satu.isi, hasLength(5));
      expect(satu.adaLagi, isTrue);
      final tiga = await repo.bacaHalaman(3, 5);
      expect(tiga.isi, hasLength(2));
      expect(tiga.adaLagi, isFalse);
    });

    test('parameter halaman tidak valid dijawab 400', () async {
      await expectLater(repo.bacaHalaman(0, 5), galatStatus(400));
    });

    test('CRUD dan pemulihan 503', () async {
      await repo.tambah(const Tugas('Kerjakan laporan'));
      final semua = await repo.baca();
      expect(semua.last.tugas.judul, 'Kerjakan laporan');
      server.gangguBerikut();
      await expectLater(repo.baca(), galatStatus(503));
      await repo.hapus(semua.last.id);
      expect((await repo.baca()).length, semua.length - 1);
    });
  });

  group('RepositoriCache', () {
    late ServerLatihan server;
    late RepositoriCache repo;
    late ServiceLokalPalsu lokal;
    var sekarang = DateTime(2026, 11, 19, 10);

    setUp(() {
      sekarang = DateTime(2026, 11, 19, 10);
      server = ServerLatihan(tugasTambahan: 10);
      lokal = ServiceLokalPalsu();
      final client = server.buatClient();
      addTearDown(client.close);
      repo = RepositoriCache(
        RepositoriApi(ServiceTugasApi(client)),
        lokal as ServiceLokal,
        sekarang: () => sekarang,
      );
    });

    test('saat 503 halaman 1 diganti data lama bertanda waktu', () async {
      final segar = await repo.bacaHalaman(1, 5);
      expect(segar.dariCache, isNull);
      server.gangguBerikut();
      sekarang = sekarang.add(const Duration(minutes: 3));
      final lama = await repo.bacaHalaman(1, 5);
      expect(lama.dariCache, DateTime(2026, 11, 19, 10));
      expect(lama.isi, hasLength(5));
    });

    test(
      'cache dipotong sesuai batas agar Muat lagi tidak mengulang',
      () async {
        await repo.bacaHalaman(1, 10);
        server.gangguBerikut();
        final lama = await repo.bacaHalaman(1, 5);
        expect(lama.isi, hasLength(5));
        expect(lama.adaLagi, isTrue);
        expect(lama.dariCache, isNotNull);
      },
    );

    test('cache yang melewati TTL tidak dipakai', () async {
      await repo.bacaHalaman(1, 5);
      server.gangguBerikut();
      sekarang = sekarang.add(const Duration(minutes: 11));
      await expectLater(repo.bacaHalaman(1, 5), galatStatus(503));
    });

    test('halaman selain 1 tidak memakai cache', () async {
      await repo.bacaHalaman(1, 5);
      server.gangguBerikut();
      await expectLater(repo.bacaHalaman(2, 5), galatStatus(503));
    });

    test('perubahan berhasil menghapus cache lama', () async {
      await repo.bacaHalaman(1, 5);
      expect(lokal.isi, contains(RepositoriCache.kunci));
      await repo.tambah(const Tugas('Kerjakan laporan'));
      expect(lokal.isi, isNot(contains(RepositoriCache.kunci)));
    });

    test('401 tidak ditutupi cache', () async {
      await repo.bacaHalaman(1, 5);
      final terkunci = ServerLatihan(wajibSesi: true);
      final client = terkunci.buatClient();
      addTearDown(client.close);
      final tanpaToken = RepositoriCache(
        RepositoriApi(ServiceTugasApi(client)),
        lokal as ServiceLokal,
        sekarang: () => sekarang,
      );
      await expectLater(tanpaToken.bacaHalaman(1, 5), galatStatus(401));
    });
  });
}
