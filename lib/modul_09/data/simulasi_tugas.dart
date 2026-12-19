import '../model/tugas.dart';
import 'tugas_contoh.dart';

/// Skenario simulasi sumber data. Dipilih lewat tombol di layar agar keadaan
/// berhasil, kosong, gagal, dan lambat dapat dicoba tanpa server.
enum Skenario { berhasil, kosong, gagal, lambat }

typedef PemuatTugas = Future<List<Tugas>> Function(Skenario skenario);

/// Meniru pembacaan data yang butuh waktu 600 milidetik.
Future<List<Tugas>> muatSimulasi(Skenario skenario) async {
  final jeda = skenario == Skenario.lambat
      ? const Duration(seconds: 3)
      : const Duration(milliseconds: 600);
  await Future<void>.delayed(jeda);
  return switch (skenario) {
    Skenario.berhasil => tugasContoh,
    Skenario.kosong => const <Tugas>[],
    Skenario.gagal => throw StateError('Sumber data gagal'),
    Skenario.lambat => tugasContoh,
  };
}
