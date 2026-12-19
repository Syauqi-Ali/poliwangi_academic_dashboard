import '../model/tugas.dart';
import 'repositori_tugas.dart';
import 'service_tugas.dart';
import 'simulasi_tugas.dart';

/// Repositori yang membaca baris mentah dari [ServiceTugas] dan memetakannya
/// ke model domain [Tugas]. Layar tidak tahu apakah sumbernya simulasi atau
/// fixture.
class RepositoriMemori implements RepositoriTugas {
  final ServiceTugas _service;

  RepositoriMemori(this._service);

  @override
  Future<List<Tugas>> ambil(Skenario skenario) async {
    final baris = await _service.ambilMentah(skenario);
    return [
      for (final b in baris)
        Tugas(b['judul'] as String, selesai: b['selesai'] as bool),
    ];
  }
}
