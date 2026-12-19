import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_09/data/simulasi_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_09/model/tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_09/ui/daftar_tugas_layar.dart';

void main() {
  testWidgets(
    'skenario lambat menahan loading dan hanya memulai satu request',
    (tester) async {
      final panggilan = <Skenario>[];
      Future<List<Tugas>> pemuat(Skenario skenario) {
        panggilan.add(skenario);
        return muatSimulasi(skenario);
      }

      await tester.pumpWidget(
        MaterialApp(home: DaftarTugasLayar(pemuat: pemuat)),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump();
      expect(find.text('Baca materi Dart'), findsOneWidget);

      await tester.tap(find.text('lambat'));
      await tester.tap(find.text('lambat'));
      expect(
        panggilan.where((skenario) => skenario == Skenario.lambat),
        hasLength(1),
      );
      await tester.pump();

      var tombolLambat = tester.widget<OutlinedButton>(
        find.widgetWithText(OutlinedButton, 'lambat'),
      );
      expect(tombolLambat.onPressed, isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 2999));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 1));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Baca materi Dart'), findsOneWidget);
      tombolLambat = tester.widget<OutlinedButton>(
        find.widgetWithText(OutlinedButton, 'lambat'),
      );
      expect(tombolLambat.onPressed, isNotNull);
    },
  );

  testWidgets('pesan error dan Coba lagi tetap ada setelah retry gagal', (
    tester,
  ) async {
    final panggilan = <Skenario>[];
    Future<List<Tugas>> pemuat(Skenario skenario) async {
      panggilan.add(skenario);
      await Future<void>.delayed(const Duration(milliseconds: 600));
      throw StateError('Sumber data gagal');
    }

    await tester.pumpWidget(
      MaterialApp(home: DaftarTugasLayar(pemuat: pemuat)),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.text('Data tidak dapat dimuat.'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);

    await tester.tap(find.text('Coba lagi'));
    await tester.pump();
    expect(panggilan, [Skenario.berhasil, Skenario.berhasil]);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.text('Data tidak dapat dimuat.'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);
  });

  testWidgets('skenario kosong menampilkan empty state', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DaftarTugasLayar()));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();

    await tester.tap(find.text('kosong'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.text('Belum ada tugas.'), findsOneWidget);
  });
}
