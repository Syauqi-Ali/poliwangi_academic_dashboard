import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_06/data/hasil_pilih.dart';
import 'package:poliwangi_academic_dashboard/modul_06/data/pemilih_lokasi.dart';
import 'package:poliwangi_academic_dashboard/modul_06/data/service_lokasi.dart';
import 'package:poliwangi_academic_dashboard/modul_06/ui/form_tugas_layar.dart';

/// Fake: keadaan perangkat diatur dari test, tanpa plugin sungguhan.
class ServiceLokasiPalsu implements ServiceLokasi {
  bool aktif = true;
  LocationPermission izin = LocationPermission.whileInUse;
  LocationPermission izinSetelahMinta = LocationPermission.denied;
  int jumlahMinta = 0;
  Object? galatPosisi;

  @override
  Future<bool> layananAktif() async => aktif;
  @override
  Future<LocationPermission> cekIzin() async => izin;
  @override
  Future<LocationPermission> mintaIzin() async {
    jumlahMinta++;
    return izinSetelahMinta;
  }

  @override
  Future<({double lintang, double bujur})> posisi() async {
    if (galatPosisi != null) throw galatPosisi!;
    return (lintang: -6.2, bujur: 106.8);
  }

  @override
  Future<void> bukaPengaturanAplikasi() async {}
  @override
  Future<void> bukaPengaturanLokasi() async {}
}

class PerangkatPalsu implements PerangkatLampiran {
  final HasilPilih hasil;
  HasilPilih? pengaturanDibuka;

  PerangkatPalsu(this.hasil);

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) async => hasil;
  @override
  Future<void> bukaPengaturan(HasilPilih hasil) async {
    pengaturanDibuka = hasil;
  }
}

void main() {
  group('pilihLokasi', () {
    test('layanan mati dilaporkan tanpa meminta izin', () async {
      final service = ServiceLokasiPalsu()..aktif = false;
      expect(await pilihLokasi(service), isA<LayananMati>());
      expect(service.jumlahMinta, 0);
    });

    test('izin ditolak, boleh diminta lagi', () async {
      final service = ServiceLokasiPalsu()..izin = LocationPermission.denied;
      expect(await pilihLokasi(service), isA<Ditolak>());
      expect(service.jumlahMinta, 1);
    });

    test('izin ditolak permanen setelah diminta', () async {
      final service = ServiceLokasiPalsu()
        ..izin = LocationPermission.denied
        ..izinSetelahMinta = LocationPermission.deniedForever;
      expect(await pilihLokasi(service), isA<DitolakPermanen>());
    });

    test('izin sudah ada: posisi diambil tanpa meminta lagi', () async {
      final service = ServiceLokasiPalsu();
      final hasil = await pilihLokasi(service);
      expect(hasil, isA<Berhasil>());
      expect((hasil as Berhasil).lampiran, 'Lokasi -6.2000, 106.8000');
      expect(service.jumlahMinta, 0);
    });

    test('galat dari plugin posisi dikembalikan sebagai Galat', () async {
      final service = ServiceLokasiPalsu()
        ..galatPosisi = Exception('plugin gagal');
      final hasil = await pilihLokasi(service);
      expect(hasil, isA<Galat>());
      expect((hasil as Galat).pesan, contains('plugin gagal'));
    });
  });

  group('FormTugasLayar', () {
    Future<PerangkatPalsu> bukaForm(WidgetTester tester, HasilPilih h) async {
      final perangkat = PerangkatPalsu(h);
      await tester.pumpWidget(
        MaterialApp(home: FormTugasLayar(perangkat: perangkat)),
      );
      await tester.tap(find.text('Pilih lokasi'));
      await tester.pumpAndSettle();
      return perangkat;
    }

    testWidgets('izin ditolak permanen menawarkan pengaturan', (tester) async {
      final perangkat = await bukaForm(tester, const DitolakPermanen());
      expect(find.textContaining('ditolak permanen'), findsOneWidget);
      await tester.tap(find.text('Buka pengaturan'));
      expect(perangkat.pengaturanDibuka, isA<DitolakPermanen>());
    });

    testWidgets('layanan mati menawarkan pengaturan', (tester) async {
      await bukaForm(tester, const LayananMati());
      expect(find.textContaining('Layanan lokasi mati'), findsOneWidget);
      expect(find.text('Buka pengaturan'), findsOneWidget);
    });

    testWidgets('izin ditolak biasa tidak menawarkan pengaturan', (
      tester,
    ) async {
      await bukaForm(tester, const Ditolak());
      expect(find.textContaining('Izin ditolak.'), findsOneWidget);
      expect(find.text('Buka pengaturan'), findsNothing);
    });

    testWidgets('lampiran berhasil dihapus beserta pesan hasilnya', (
      tester,
    ) async {
      await bukaForm(tester, const Berhasil('Lokasi -6.2000, 106.8000'));
      expect(find.text('Pilih kamera'), findsOneWidget);
      expect(find.text('Lampiran: Lokasi -6.2000, 106.8000'), findsOneWidget);
      expect(find.text('Lampiran dipilih.'), findsOneWidget);
      await tester.tap(find.text('Hapus lampiran'));
      await tester.pumpAndSettle();
      expect(find.text('Lampiran: Lokasi -6.2000, 106.8000'), findsNothing);
      expect(find.text('Lampiran dipilih.'), findsNothing);
    });
  });
}
