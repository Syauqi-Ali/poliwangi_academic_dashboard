import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/repositori_memori.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/repositori_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/service_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/simulasi_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/model/tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/state/daftar_tugas_notifier.dart';

/// Fake: baris mentah diatur dari test.
class ServicePalsu implements ServiceTugas {
  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async => [
    {'judul': 'Dari fake', 'selesai': true},
  ];
}

/// Langkah 8: fake repositori untuk menguji ViewModel tanpa Service.
/// Isinya ditentukan uji, dan skenario terakhir dicatat agar uji dapat
/// memeriksa apa yang diminta ViewModel.
class RepositoriPalsu implements RepositoriTugas {
  final List<Tugas> isi;
  Skenario? terakhir;

  RepositoriPalsu(this.isi);

  @override
  Future<List<Tugas>> ambil(Skenario skenario) async {
    terakhir = skenario;
    if (skenario == Skenario.gagal) throw StateError('Repositori palsu');
    return skenario == Skenario.kosong ? const [] : isi;
  }
}

void main() {
  test('repositori memetakan baris mentah ke model Tugas', () async {
    final hasil = await RepositoriMemori(ServicePalsu())
        .ambil(Skenario.berhasil);
    expect(hasil.single.judul, 'Dari fake');
    expect(hasil.single.selesai, isTrue);
  });

  test('skenario fixture: berhasil, kosong, gagal', () async {
    final repo = RepositoriMemori(const ServiceFixture());
    expect((await repo.ambil(Skenario.berhasil)).length, 1);
    expect(await repo.ambil(Skenario.kosong), isEmpty);
    await expectLater(repo.ambil(Skenario.gagal), throwsStateError);
  });

  test('ServiceSimulasi, ServiceFixture, dan ServiceTiga berbeda', () async {
    final simulasi = await RepositoriMemori(const ServiceSimulasi())
        .ambil(Skenario.berhasil);
    final fixture = await RepositoriMemori(const ServiceFixture())
        .ambil(Skenario.berhasil);
    final tiga = await RepositoriMemori(const ServiceTiga())
        .ambil(Skenario.berhasil);

    expect(simulasi.map((tugas) => tugas.judul), [
      'Baca materi Dart',
      'Rancang layar daftar',
    ]);
    expect(fixture.single.judul, 'Tugas dari fixture');
    expect(tiga.map((tugas) => tugas.judul), [
      'Tugas sumber tiga: laporan praktikum',
      'Tugas sumber tiga: presentasi kelompok',
      'Tugas sumber tiga: rangkuman materi',
    ]);
  });

  // Langkah 8: kriteria penerimaan RepositoriPalsu.
  test('ViewModel memuat lewat kontrak repositori', () async {
    final repo = RepositoriPalsu(const [Tugas('Dari repositori palsu')]);
    final state = DaftarTugasNotifier(repo.ambil);
    addTearDown(state.dispose);

    await state.muat(Skenario.berhasil);
    expect(repo.terakhir, Skenario.berhasil);
    expect(state.daftar.single.judul, 'Dari repositori palsu');

    await state.muat(Skenario.kosong);
    expect(state.daftar, isEmpty);

    await state.muat(Skenario.gagal);
    expect(repo.terakhir, Skenario.gagal);
    expect(state.gagal, isTrue);
  });
}
