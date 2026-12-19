import 'package:poliwangi_academic_dashboard/modul_13/data/service_lokal.dart';

/// Fake penyimpanan lokal: peta dalam memori. Dipakai bersama oleh test
/// pertemuan 12 sampai 14. Pertemuan 14 menambahkan `ServiceAmanPalsu`.
class ServiceLokalPalsu implements ServiceLokal {
  final isi = <String, String>{};

  @override
  Future<String?> baca(String kunci) async => isi[kunci];
  @override
  Future<void> tulis(String kunci, String nilai) async => isi[kunci] = nilai;
  @override
  Future<void> hapus(String kunci) async => isi.remove(kunci);
}
