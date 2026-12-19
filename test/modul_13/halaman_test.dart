import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poliwangi_academic_dashboard/modul_13/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_13/data/repositori_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_13/model/halaman.dart';
import 'package:poliwangi_academic_dashboard/modul_13/model/rekaman_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_13/model/tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_13/state/daftar_tugas_notifier.dart';
import 'package:poliwangi_academic_dashboard/modul_13/ui/daftar_tugas_layar.dart';

/// Repositori memori yang gagal satu kali saat membaca halaman tertentu.
class RepositoriGagalSekali extends RepositoriMemori {
  int gagalPadaHalaman;

  RepositoriGagalSekali(this.gagalPadaHalaman);

  @override
  Future<Halaman<RekamanTugas>> bacaHalaman(int halaman, int batas) {
    if (halaman == gagalPadaHalaman) {
      gagalPadaHalaman = -1;
      throw StateError('Server sibuk');
    }
    return super.bacaHalaman(halaman, batas);
  }
}

Future<RepositoriTugas> isi(RepositoriTugas repo, int jumlah) async {
  for (var i = 1; i <= jumlah; i++) {
    await repo.tambah(Tugas('Tugas tambahan $i'));
  }
  return repo;
}

void main() {
  test('muat lalu muatLagi menambah halaman sampai akhir', () async {
    final notifier = DaftarTugasNotifier(
      await isi(RepositoriMemori(), 3),
      batas: 2,
    );
    await notifier.muat();
    expect(notifier.daftar, hasLength(2));
    expect(notifier.adaLagi, isTrue);
    await notifier.muatLagi();
    await notifier.muatLagi();
    expect(notifier.daftar, hasLength(5));
    expect(notifier.adaLagi, isFalse);
    await notifier.muatLagi();
    expect(notifier.daftar, hasLength(5));
  });

  test('galat halaman berikutnya dapat dicoba lagi', () async {
    final notifier = DaftarTugasNotifier(
      await isi(RepositoriGagalSekali(2), 3),
      batas: 2,
    );
    await notifier.muat();
    await notifier.muatLagi();
    expect(notifier.pesanHalaman, contains('Server sibuk'));
    expect(notifier.daftar, hasLength(2));
    await notifier.muatLagi();
    expect(notifier.pesanHalaman, isNull);
    expect(notifier.daftar, hasLength(4));
  });

  test('refresh gagal tidak membuat halaman berikutnya berulang', () async {
    final repo = RepositoriGagalSekali(-1);
    await isi(repo, 3);
    final notifier = DaftarTugasNotifier(repo, batas: 2);
    addTearDown(notifier.dispose);

    await notifier.muat();
    await notifier.muatLagi();
    final sebelum = notifier.daftar.map((rekaman) => rekaman.id).toList();

    repo.gagalPadaHalaman = 1;
    await notifier.muat();
    expect(notifier.pesan, contains('Server sibuk'));
    expect(notifier.daftar.map((rekaman) => rekaman.id), sebelum);

    await notifier.muatLagi();
    final id = notifier.daftar.map((rekaman) => rekaman.id).toList();
    expect(id, [for (final rekaman in await repo.baca()) rekaman.id]);
    expect(id.toSet(), hasLength(5));
    expect(notifier.adaLagi, isFalse);
  });

  test('ubah setelah muat lagi mempertahankan halaman yang terbuka', () async {
    final notifier = DaftarTugasNotifier(
      await isi(RepositoriMemori(), 3),
      batas: 2,
    );
    await notifier.muat();
    await notifier.muatLagi();
    final rekaman = notifier.daftar.last;
    await notifier.ubah(RekamanTugas(rekaman.id, rekaman.tugas.ubahStatus()));
    expect(notifier.daftar, hasLength(4));
    expect(notifier.daftar.last.tugas.selesai, isTrue);
  });

  testWidgets('layar menampilkan Muat lagi sampai semua dimuat', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(800, 4000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: DaftarTugasLayar(
          repositori: await isi(RepositoriMemori(), 4),
          sumber: 'Uji',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Muat lagi'), findsOneWidget);
    await tester.tap(find.text('Muat lagi'));
    await tester.pumpAndSettle();
    expect(find.text('Semua tugas sudah dimuat.'), findsOneWidget);
    expect(find.text('Muat lagi'), findsNothing);
  });
}
