import 'package:geolocator/geolocator.dart';

import 'hasil_pilih.dart';
import 'service_lokasi.dart';

/// Mengubah urutan pemeriksaan lokasi menjadi satu [HasilPilih].
///
/// Urutannya mengikuti README `geolocator`: layanan hidup, cek izin, minta
/// izin jika masih `denied`, lalu ambil posisi.
Future<HasilPilih> pilihLokasi(ServiceLokasi service) async {
  try {
    if (!await service.layananAktif()) return const LayananMati();
    var izin = await service.cekIzin();
    if (izin == LocationPermission.denied) izin = await service.mintaIzin();
    switch (izin) {
      case LocationPermission.deniedForever:
        return const DitolakPermanen();
      case LocationPermission.denied:
      case LocationPermission.unableToDetermine:
        return const Ditolak();
      case LocationPermission.whileInUse:
      case LocationPermission.always:
        final p = await service.posisi();
        final lintang = p.lintang.toStringAsFixed(4);
        final bujur = p.bujur.toStringAsFixed(4);
        return Berhasil('Lokasi $lintang, $bujur');
    }
  } catch (galat) {
    return Galat('Lokasi tidak dapat dibaca: $galat');
  }
}
