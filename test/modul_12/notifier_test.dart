import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_12/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_12/model/rekaman_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_12/model/tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_12/state/daftar_tugas_notifier.dart';

// Versi pertemuan 12: notifier kini bekerja di atas kontrak CRUD, sehingga
// setiap aksi memberi tahu dua kali (mulai sibuk dan selesai).
void main() {
  late DaftarTugasNotifier state;

  setUp(() async {
    state = DaftarTugasNotifier(RepositoriMemori());
    await state.muat();
  });

  tearDown(() => state.dispose());

  test('ubah memberi tahu saat mulai dan selesai', () async {
    var panggilan = 0;
    state.addListener(() => panggilan++);
    final kedua = state.daftar[1];

    await state.ubah(RekamanTugas(kedua.id, kedua.tugas.ubahStatus()));

    expect(panggilan, 2);
  });

  test('ubah hanya mengganti rekaman dengan ID itu', () async {
    final kedua = state.daftar[1];

    await state.ubah(RekamanTugas(kedua.id, kedua.tugas.ubahStatus()));

    expect(state.daftar[1].tugas.selesai, isTrue);
    expect(state.daftar[0].tugas.selesai, isFalse);
  });

  test('tambah menaruh tugas di akhir', () async {
    await state.tambah(const Tugas('Kerjakan laporan'));

    expect(state.daftar.length, 3);
    expect(state.daftar.last.tugas.judul, 'Kerjakan laporan');
  });
}
