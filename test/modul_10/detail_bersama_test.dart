import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_10/data/simulasi_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_10/data/tugas_contoh.dart';
import 'package:poliwangi_academic_dashboard/modul_10/model/tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_10/ui/daftar_tugas_layar.dart';

Future<List<Tugas>> ambilPalsu(Skenario skenario) async => switch (skenario) {
  Skenario.berhasil => tugasContoh,
  Skenario.kosong => const <Tugas>[],
  Skenario.gagal => throw StateError('Sumber data gagal'),
};

Future<void> bukaDaftar(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(home: DaftarTugasLayar(ambil: ambilPalsu)),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('perubahan dari daftar terlihat pada detail', (tester) async {
    await bukaDaftar(tester);
    expect(find.text('Belum selesai'), findsNWidgets(2));

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Baca materi Dart'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<CheckboxListTile>(find.byType(CheckboxListTile)).value,
      isTrue,
    );
    expect(find.text('1 dari 2 selesai'), findsOneWidget);
  });

  testWidgets('detail menghitung ulang dan daftar memakai status terakhir', (
    tester,
  ) async {
    await bukaDaftar(tester);
    await tester.tap(find.text('Baca materi Dart'));
    await tester.pumpAndSettle();
    expect(find.text('0 dari 2 selesai'), findsOneWidget);

    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    expect(find.text('1 dari 2 selesai'), findsOneWidget);

    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    expect(find.text('0 dari 2 selesai'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Belum selesai'), findsNWidgets(2));
    expect(tester.widget<Checkbox>(find.byType(Checkbox).first).value, isFalse);
  });

  testWidgets('status selesai pulih setelah state kosong dan error', (
    tester,
  ) async {
    await bukaDaftar(tester);
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox).first).value, isTrue);

    await tester.tap(find.text('kosong'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada tugas.'), findsOneWidget);

    await tester.tap(find.text('gagal'));
    await tester.pumpAndSettle();
    expect(find.text('Data tidak dapat dimuat.'), findsOneWidget);

    await tester.tap(find.text('berhasil'));
    await tester.pumpAndSettle();
    expect(find.text('Baca materi Dart'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);
    expect(tester.widget<Checkbox>(find.byType(Checkbox).first).value, isTrue);
  });
}
