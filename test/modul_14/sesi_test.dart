import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/repositori_cache.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/server_latihan.dart';
import 'package:poliwangi_academic_dashboard/modul_14/sesi/sesi_notifier.dart';
import 'package:poliwangi_academic_dashboard/modul_14/ui/gerbang_sesi.dart';

import 'palsu.dart';

Widget buka(ServiceAmanPalsu aman, ServiceLokalPalsu lokal) => MaterialApp(
  home: GerbangSesi(
    aman: aman,
    lokal: lokal,
    server: ServerLatihan(wajibSesi: true, tugasTambahan: 10),
  ),
);

Future<void> masukLatihan(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).at(0), 'mahasiswa');
  await tester.enterText(find.byType(TextField).at(1), 'latihan');
  await tester.tap(find.text('Masuk'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('login menyimpan token di penyimpanan aman, bukan lokal', (
    tester,
  ) async {
    final aman = ServiceAmanPalsu();
    final lokal = ServiceLokalPalsu();
    await tester.pumpWidget(buka(aman, lokal));
    await tester.pumpAndSettle();
    await masukLatihan(tester);
    expect(find.text('Sesi aktif · server latihan'), findsOneWidget);
    expect(aman.isi[SesiNotifier.kunciToken], 'token-latihan');
    expect(lokal.isi.values.join(), isNot(contains('token-latihan')));
  });

  testWidgets('token tersimpan yang masih berlaku memulihkan sesi', (
    tester,
  ) async {
    final aman = ServiceAmanPalsu()
      ..isi[SesiNotifier.kunciToken] = 'token-latihan';
    await tester.pumpWidget(buka(aman, ServiceLokalPalsu()));
    await tester.pumpAndSettle();
    expect(find.text('Sesi aktif · server latihan'), findsOneWidget);
    expect(find.text('Masuk'), findsNothing);
  });

  testWidgets('token kedaluwarsa dibersihkan dan kembali ke form masuk', (
    tester,
  ) async {
    final aman = ServiceAmanPalsu()
      ..isi[SesiNotifier.kunciToken] = 'token-basi';
    await tester.pumpWidget(buka(aman, ServiceLokalPalsu()));
    await tester.pumpAndSettle();
    expect(
      find.text('Sesi berakhir (401). Silakan masuk kembali.'),
      findsOneWidget,
    );
    expect(find.text('Masuk'), findsOneWidget);
    expect(aman.isi, isEmpty);
  });

  testWidgets('keluar menghapus token dan cache', (tester) async {
    final aman = ServiceAmanPalsu();
    final lokal = ServiceLokalPalsu();
    await tester.pumpWidget(buka(aman, lokal));
    await tester.pumpAndSettle();
    await masukLatihan(tester);
    expect(lokal.isi, contains(RepositoriCache.kunci));
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    expect(find.text('Anda sudah keluar.'), findsOneWidget);
    expect(aman.isi, isEmpty);
    expect(lokal.isi, isNot(contains(RepositoriCache.kunci)));
  });

  testWidgets('akhiri sesi server memicu 401 dan membersihkan sesi', (
    tester,
  ) async {
    final aman = ServiceAmanPalsu();
    await tester.pumpWidget(buka(aman, ServiceLokalPalsu()));
    await tester.pumpAndSettle();
    await masukLatihan(tester);
    await tester.tap(find.text('Akhiri sesi server'));
    await tester.pumpAndSettle();
    expect(
      find.text('Sesi berakhir (401). Silakan masuk kembali.'),
      findsOneWidget,
    );
    expect(aman.isi, isEmpty);
  });
}
