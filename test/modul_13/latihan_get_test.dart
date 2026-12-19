import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_13/latihan_get.dart';

void main() {
  testWidgets('GET membedakan data, respons kosong, dan 503', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LatihanGet()));
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Baca materi Dart'), findsOneWidget);

    await tester.tap(find.text('Simulasikan kosong'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada tugas.'), findsOneWidget);

    await tester.tap(find.text('Simulasikan 503'));
    await tester.pumpAndSettle();
    expect(find.text('Permintaan gagal (HTTP 503).'), findsOneWidget);
    expect(find.text('Belum ada tugas.'), findsNothing);

    await tester.tap(find.text('Muat ulang'));
    await tester.pumpAndSettle();
    expect(find.text('Baca materi Dart'), findsOneWidget);
  });
}
