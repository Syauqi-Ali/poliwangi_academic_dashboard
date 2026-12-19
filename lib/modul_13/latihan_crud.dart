// ignore_for_file: avoid_print
import 'data/repositori_api.dart';
import 'data/server_latihan.dart';
import 'data/service_tugas_api.dart';
import 'model/rekaman_tugas.dart';
import 'model/tugas.dart';

Future<void> main() async {
  final client = ServerLatihan().buatClient();
  final repo = RepositoriApi(ServiceTugasApi(client));
  const judul = 'Kerjakan laporan';

  try {
    final sebelum = await repo.baca();
    print('GET: ${sebelum.length} tugas awal.');

    await repo.tambah(Tugas(judul));
    final setelahTambah = await repo.baca();
    final baru = setelahTambah.singleWhere((item) => item.tugas.judul == judul);
    print('POST: tugas baru mendapat ID ${baru.id}.');

    await repo.ubah(RekamanTugas(baru.id, baru.tugas.ubahStatus()));
    final setelahUbah = await repo.baca();
    final diubah = setelahUbah.singleWhere((item) => item.id == baru.id);
    print('PUT: ID ${diubah.id}, selesai=${diubah.tugas.selesai}.');

    await repo.hapus(baru.id);
    final setelahHapus = await repo.baca();
    final masihAda = setelahHapus.any((item) => item.id == baru.id);
    print('DELETE: ID ${baru.id} masih ada=$masihAda.');

    if (setelahTambah.length != sebelum.length + 1 ||
        !diubah.tugas.selesai ||
        masihAda ||
        setelahHapus.length != sebelum.length) {
      throw StateError('Hasil CRUD berbeda dari kontrak latihan.');
    }
  } finally {
    client.close();
  }
}
