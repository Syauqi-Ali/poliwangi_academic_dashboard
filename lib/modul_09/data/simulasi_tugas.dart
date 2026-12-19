import '../model/tugas.dart';
import 'tugas_contoh.dart';

/// Skenario simulasi sumber data. Dipilih lewat tombol di layar agar tiga
/// keadaan (berhasil, kosong, gagal) dapat dicoba tanpa server.
enum Skenario { berhasil, kosong, gagal }

/// Meniru pembacaan data yang butuh waktu 600 milidetik.
Future<List<Tugas>> muatSimulasi(Skenario skenario) async {
  await Future<void>.delayed(const Duration(milliseconds: 600));
  return switch (skenario) {
    Skenario.berhasil => tugasContoh,
    Skenario.kosong => const <Tugas>[],
    Skenario.gagal => throw StateError('Sumber data gagal'),
  };
}
