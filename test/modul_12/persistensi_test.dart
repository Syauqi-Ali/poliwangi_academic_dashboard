import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/service_lokal.dart';
import 'package:poliwangi_academic_dashboard/modul_12/ui/daftar_tugas_layar.dart';

class ServiceLokalPalsu implements ServiceLokal {
  final Map<String, String> isi = {};

  @override
  Future<String?> baca(String kunci) async => isi[kunci];

  @override
  Future<void> tulis(String kunci, String nilai) async {
    isi[kunci] = nilai;
  }

  @override
  Future<void> hapus(String kunci) async {
    isi.remove(kunci);
  }
}

Future<void> bukaLayar(WidgetTester tester, RepositoriTugas repositori) async {
  await tester.pumpWidget(
    MaterialApp(
      home: DaftarTugasLayar(
        repositori: repositori,
        sumber: 'Sumber: uji fake',
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> mulaiUlangLayar(
  WidgetTester tester,
  RepositoriTugas repositori,
) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpWidget(
    MaterialApp(
      home: DaftarTugasLayar(
        repositori: repositori,
        sumber: 'Sumber: uji fake',
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> tambahTugas(WidgetTester tester, String judul) async {
  await tester.tap(find.byTooltip('Tambah tugas'));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextFormField), judul);
  await tester.tap(find.text('Simpan'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'data awal, tersimpan, lalu daftar kosong bertahan saat restart',
    (tester) async {
      final service = ServiceLokalPalsu();
      await bukaLayar(tester, RepositoriLokal(service));
      expect(find.text('Baca materi Dart'), findsOneWidget);
      expect(find.text('Rancang layar daftar'), findsOneWidget);

      await tambahTugas(tester, 'Tugas tambahan satu');
      await tambahTugas(tester, 'Tugas tambahan dua');
      await mulaiUlangLayar(tester, RepositoriLokal(service));
      expect(find.text('Tugas tambahan satu'), findsOneWidget);
      expect(find.text('Tugas tambahan dua'), findsOneWidget);

      for (final judul in [
        'Baca materi Dart',
        'Rancang layar daftar',
        'Tugas tambahan satu',
        'Tugas tambahan dua',
      ]) {
        await tester.tap(find.byTooltip('Hapus $judul'));
        await tester.pumpAndSettle();
      }
      await mulaiUlangLayar(tester, RepositoriLokal(service));
      expect(find.text('Belum ada tugas.'), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
    },
  );

  testWidgets('local bertahan setelah restart, memory kembali ke contoh', (
    tester,
  ) async {
    const judulTambahan = 'Tugas perbandingan bersama';
    final service = ServiceLokalPalsu();
    await bukaLayar(tester, RepositoriLokal(service));
    await tambahTugas(tester, judulTambahan);
    await mulaiUlangLayar(tester, RepositoriLokal(service));
    expect(find.text(judulTambahan), findsOneWidget);

    final repositoryMemori = RepositoriMemori();
    await bukaLayar(tester, repositoryMemori);
    await tambahTugas(tester, judulTambahan);
    await mulaiUlangLayar(tester, RepositoriMemori());
    expect(find.text(judulTambahan), findsNothing);
    expect(find.text('Baca materi Dart'), findsOneWidget);
    expect(find.text('Rancang layar daftar'), findsOneWidget);
  });

  test('JSON rusak menjadi StateError dengan pesan yang ditentukan', () async {
    final service = ServiceLokalPalsu()
      ..isi[RepositoriLokal.kunci] = 'bukan json';
    final repositori = RepositoriLokal(service);

    await expectLater(
      repositori.baca(),
      throwsA(
        isA<StateError>().having(
          (galat) => galat.message,
          'message',
          'Data tersimpan rusak.',
        ),
      ),
    );
  });

  testWidgets('pesan JSON rusak diteruskan ke layar', (tester) async {
    final service = ServiceLokalPalsu()
      ..isi[RepositoriLokal.kunci] = 'bukan json';
    final repositori = RepositoriLokal(service);

    await bukaLayar(tester, repositori);

    expect(find.text('Bad state: Data tersimpan rusak.'), findsOneWidget);
  });
}
