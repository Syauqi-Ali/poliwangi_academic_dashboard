import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/service_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/simulasi_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/ui/daftar_tugas_layar.dart';

class ServiceGagalSekali implements ServiceTugas {
  int panggilan = 0;

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    panggilan++;
    if (panggilan == 1) throw StateError('Gangguan sementara');
    return const [
      {'judul': 'Pulih setelah retry', 'selesai': false},
    ];
  }
}

void main() {
  testWidgets('Coba lagi memulihkan service yang gagal sekali', (tester) async {
    final service = ServiceGagalSekali();
    final repositori = RepositoriMemori(service);

    await tester.pumpWidget(
      MaterialApp(home: DaftarTugasLayar(ambil: repositori.ambil)),
    );
    await tester.pumpAndSettle();
    expect(service.panggilan, 1);
    expect(find.text('Data tidak dapat dimuat.'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);

    await tester.tap(find.text('Coba lagi'));
    await tester.pumpAndSettle();
    expect(service.panggilan, 2);
    expect(find.text('Pulih setelah retry'), findsOneWidget);
    expect(find.text('Data tidak dapat dimuat.'), findsNothing);
  });
}
