import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/repositori_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/service_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_14/model/tugas.dart';

import 'palsu.dart';

void main() {
  test('rahasia hanya masuk ServiceAman, tidak ke penyimpanan lokal', () async {
    final lokal = ServiceLokalPalsu();
    final aman = ServiceAmanPalsu();
    await aman.tulis('token_sesi', 'rahasia-123');
    await RepositoriLokal(lokal as ServiceLokal).tambah(const Tugas('Kerjakan laporan'));
    expect(await aman.baca('token_sesi'), 'rahasia-123');
    expect(lokal.isi.values.join(), isNot(contains('rahasia-123')));
    expect(lokal.isi.containsKey('token_sesi'), isFalse);
  });

  test('hapus menghilangkan rahasia dari ServiceAman', () async {
    final aman = ServiceAmanPalsu();
    await aman.tulis('token_sesi', 'rahasia-123');
    await aman.hapus('token_sesi');
    expect(await aman.baca('token_sesi'), isNull);
  });
}
