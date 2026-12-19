import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_12/model/rekaman_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_12/model/tugas.dart';

import 'palsu.dart';

// Kontrak CRUD yang sama diuji pada kedua implementasi.
void ujiKontrak(String nama, RepositoriTugas Function() buat) {
  test('$nama: tambah, ubah, hapus', () async {
    final repo = buat();
    await repo.tambah(const Tugas('Kerjakan laporan'));
    final baru = (await repo.baca()).last;
    expect(baru.tugas.judul, 'Kerjakan laporan');
    await repo.ubah(RekamanTugas(baru.id, baru.tugas.ubahStatus()));
    expect((await repo.baca()).last.tugas.selesai, isTrue);
    await repo.hapus(baru.id);
    expect((await repo.baca()).map((r) => r.id), isNot(contains(baru.id)));
  });
}

void main() {
  ujiKontrak('RepositoriMemori', RepositoriMemori.new);
  ujiKontrak('RepositoriLokal', () => RepositoriLokal(ServiceLokalPalsu()));

  test('RepositoriLokal menulis satu teks JSON pada kunci tetap', () async {
    final service = ServiceLokalPalsu();
    await RepositoriLokal(service).tambah(const Tugas('Kerjakan laporan'));
    expect(service.isi.keys, [RepositoriLokal.kunci]);
    expect(service.isi[RepositoriLokal.kunci], contains('Kerjakan laporan'));
  });
}
