import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_10/data/simulasi_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_10/model/tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_10/state/daftar_tugas_notifier.dart';

/// Sumber palsu tanpa jeda, sehingga uji tidak menunggu 600 ms dan
/// hasilnya selalu sama.
Future<List<Tugas>> ambilPalsu(Skenario skenario) async {
  return switch (skenario) {
    Skenario.berhasil => const [
      Tugas('Baca materi Dart'),
      Tugas('Rancang layar daftar'),
    ],
    Skenario.kosong => const <Tugas>[],
    Skenario.gagal => throw StateError('Sumber palsu gagal'),
  };
}

void main() {
  late DaftarTugasNotifier state;

  setUp(() async {
    state = DaftarTugasNotifier(ambilPalsu);
    await state.muat(Skenario.berhasil);
  });

  tearDown(() => state.dispose());

  test('ubah memanggil listener tepat sekali', () {
    var panggilan = 0;
    state.addListener(() => panggilan++);

    state.ubah(1);

    expect(panggilan, 1);
  });

  test('ubah hanya mengganti item pada indeks itu', () {
    final pertamaSebelum = state.daftar[0];

    state.ubah(1);

    expect(state.daftar[1].selesai, isTrue);
    // Item lain tetap objek yang sama, bukan sekadar bernilai sama.
    expect(state.daftar[0], same(pertamaSebelum));
    expect(state.daftar[0].selesai, isFalse);
  });

  // Langkah 9: uji yang ditulis sendiri untuk aksi tambah.
  test('tambah menaruh tugas di akhir dan memberi tahu sekali', () {
    var panggilan = 0;
    state.addListener(() => panggilan++);

    state.tambah(const Tugas('Kerjakan laporan'));

    expect(panggilan, 1);
    expect(state.daftar.length, 3);
    expect(state.daftar.last.judul, 'Kerjakan laporan');
  });

  test('muat gagal menyalakan gagal dan mematikan memuat', () async {
    await state.muat(Skenario.gagal);

    expect(state.gagal, isTrue);
    expect(state.memuat, isFalse);
  });
}
