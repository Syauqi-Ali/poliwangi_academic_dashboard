import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/sinkron_simulasi.dart';
import 'package:poliwangi_academic_dashboard/modul_12/ui/widget/progres_sinkron.dart';

void main() {
  test('sinkronSimulasi memancarkan nilai naik sampai 1.0', () async {
    final nilai = await sinkronSimulasi(jeda: Duration.zero).toList();
    expect(nilai.first, 0.0);
    expect(nilai.last, 1.0);
    expect(nilai, orderedEquals([...nilai]..sort()));
  });

  test('sinkronSimulasi gagal berhenti dengan galat', () async {
    await expectLater(
      sinkronSimulasi(gagal: true, jeda: Duration.zero),
      emitsThrough(emitsError(isA<StateError>())),
    );
  });

  testWidgets('ProgresSinkron mengikuti aliran dari luar', (tester) async {
    final kontrol = StreamController<double>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ProgresSinkron(mulai: () => kontrol.stream)),
      ),
    );
    expect(find.byType(LinearProgressIndicator), findsNothing);
    await tester.tap(find.text('Sinkronkan'));
    // Pump pertama memasang langganan, pump kedua menerima nilai.
    await tester.pump();
    kontrol.add(0.5);
    await tester.pump();
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, 0.5);
    unawaited(kontrol.close());
    // Pump pertama mengantar event selesai, pump kedua membangun ulang layar.
    await tester.pump();
    await tester.pump();
    expect(find.text('Sinkronisasi selesai.'), findsOneWidget);
  });

  testWidgets('ProgresSinkron menampilkan galat aliran', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProgresSinkron(
            mulai: () => sinkronSimulasi(gagal: true, jeda: Duration.zero),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Sinkronkan'));
    await tester.pumpAndSettle();
    expect(find.text('Sinkronisasi terputus.'), findsOneWidget);
  });

  testWidgets('percobaan ulang setelah galat mulai dari keadaan bersih', (
    tester,
  ) async {
    var percobaan = 0;
    final kontrol = StreamController<double>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProgresSinkron(
            mulai: () => ++percobaan == 1
                ? sinkronSimulasi(gagal: true, jeda: Duration.zero)
                : kontrol.stream,
          ),
        ),
      ),
    );
    await tester.tap(find.text('Sinkronkan'));
    await tester.pumpAndSettle();
    expect(find.text('Sinkronisasi terputus.'), findsOneWidget);

    await tester.tap(find.text('Sinkronkan'));
    await tester.pump();
    final tombol = tester.widget<OutlinedButton>(find.byType(OutlinedButton));
    expect(tombol.onPressed, isNull);
    expect(find.text('Sinkronisasi terputus.'), findsNothing);
    unawaited(kontrol.close());
    await tester.pump();
  });
}
