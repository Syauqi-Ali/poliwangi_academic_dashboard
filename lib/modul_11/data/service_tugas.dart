import 'simulasi_tugas.dart';

/// Baris data mentah, bentuknya mirip JSON hasil decode.
typedef BarisMentah = Map<String, Object?>;

/// Service: lapisan terendah yang membungkus satu sumber data mentah.
///
/// Service tidak menyimpan state dan tidak mengenal model domain `Tugas`.
/// Pemetaan ke model dilakukan oleh repositori, sehingga asal data
/// tersembunyi dari layar dan ViewModel.
abstract interface class ServiceTugas {
  Future<List<BarisMentah>> ambilMentah(Skenario skenario);
}

/// Sumber memori dengan jeda 600 ms, meniru pembacaan yang butuh waktu.
class ServiceSimulasi implements ServiceTugas {
  const ServiceSimulasi();

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return switch (skenario) {
      Skenario.berhasil => const [
        {'judul': 'Baca materi Dart', 'selesai': false},
        {'judul': 'Rancang layar daftar', 'selesai': false},
      ],
      Skenario.kosong => const [],
      Skenario.gagal => throw StateError('Sumber data gagal'),
    };
  }
}

/// Data tetap tanpa jeda untuk demonstrasi dan pengujian.
class ServiceFixture implements ServiceTugas {
  const ServiceFixture();

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    return switch (skenario) {
      Skenario.berhasil => const [
        {'judul': 'Tugas dari fixture', 'selesai': false},
      ],
      Skenario.kosong => const [],
      Skenario.gagal => throw StateError('Fixture gagal'),
    };
  }
}

/// Sumber ketiga dengan kumpulan tugas berbeda untuk pemilihan lewat
/// `--dart-define=SUMBER=tiga`.
class ServiceTiga implements ServiceTugas {
  const ServiceTiga();

  @override
  Future<List<BarisMentah>> ambilMentah(Skenario skenario) async {
    return switch (skenario) {
      Skenario.berhasil => const [
        {'judul': 'Tugas sumber tiga: laporan praktikum', 'selesai': false},
        {'judul': 'Tugas sumber tiga: presentasi kelompok', 'selesai': true},
        {'judul': 'Tugas sumber tiga: rangkuman materi', 'selesai': false},
      ],
      Skenario.kosong => const [],
      Skenario.gagal => throw StateError('Sumber tiga gagal'),
    };
  }
}
