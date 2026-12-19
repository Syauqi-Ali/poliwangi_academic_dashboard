import '../model/halaman.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import 'repositori_tugas.dart';
import 'service_tugas_api.dart';
import 'tugas_dto.dart';

/// Implementasi kontrak [RepositoriTugas] di atas [ServiceTugasApi].
/// Tugasnya memetakan DTO ke model domain; layar tidak melihat DTO.
class RepositoriApi implements RepositoriTugas {
  final ServiceTugasApi _api;

  RepositoriApi(this._api);

  @override
  Future<List<RekamanTugas>> baca() async => [
    for (final dto in await _api.daftar()) dto.keRekaman(),
  ];

  @override
  Future<Halaman<RekamanTugas>> bacaHalaman(int halaman, int batas) async {
    final dto = await _api.halaman(halaman, batas);
    return Halaman([
      for (final item in dto.isi) item.keRekaman(),
    ], adaLagi: dto.adaLagi);
  }

  @override
  Future<void> tambah(Tugas tugas) => _api.buat(TugasDto.dariTugas(tugas));

  @override
  Future<void> ubah(RekamanTugas rekaman) =>
      _api.perbarui(TugasDto.dariRekaman(rekaman));

  @override
  Future<void> hapus(int id) => _api.hapus(id);
}
