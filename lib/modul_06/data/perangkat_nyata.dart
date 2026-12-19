import 'hasil_pilih.dart';
import 'pemilih_berkas.dart';
import 'pemilih_foto.dart';
import 'pemilih_lokasi.dart';
import 'service_lokasi.dart';

/// Menghubungkan form ke plugin sungguhan: foto, berkas, dan lokasi.
class PerangkatNyata implements PerangkatLampiran {
  final ServiceLokasi _lokasi;

  const PerangkatNyata([this._lokasi = const ServiceGeolocator()]);

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) => switch (sumber) {
    SumberLampiran.foto => pilihFoto(),
    SumberLampiran.kamera => pilihKamera(),
    SumberLampiran.berkas => pilihBerkas(),
    SumberLampiran.lokasi => pilihLokasi(_lokasi),
  };

  @override
  Future<void> bukaPengaturan(HasilPilih hasil) => switch (hasil) {
    LayananMati() => _lokasi.bukaPengaturanLokasi(),
    DitolakPermanen() => _lokasi.bukaPengaturanAplikasi(),
    // Keadaan lain tidak menampilkan tombol pengaturan, jadi tidak ada aksi.
    Berhasil() || Dibatalkan() || Ditolak() || Galat() => Future.value(),
  };
}
