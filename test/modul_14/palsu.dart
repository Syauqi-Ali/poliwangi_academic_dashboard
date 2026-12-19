import 'package:poliwangi_academic_dashboard/modul_14/data/service_aman.dart';
import 'package:poliwangi_academic_dashboard/modul_14/data/service_lokal.dart';

/// Fake penyimpanan lokal: peta dalam memori. Dipakai bersama oleh test
/// pertemuan 12 sampai 15.
class ServiceLokalPalsu implements ServiceLokal {
  final isi = <String, String>{};

  @override
  Future<String?> baca(String kunci) async => isi[kunci];
  @override
  Future<void> tulis(String kunci, String nilai) async => isi[kunci] = nilai;
  @override
  Future<void> hapus(String kunci) async => isi.remove(kunci);
}

/// Fake penyimpanan aman (baru pada pertemuan 14), terpisah dari
/// [ServiceLokalPalsu] seperti pada aplikasi sungguhan.
class ServiceAmanPalsu implements ServiceAman {
  final isi = <String, String>{};

  @override
  Future<String?> baca(String kunci) async => isi[kunci];
  @override
  Future<void> tulis(String kunci, String nilai) async => isi[kunci] = nilai;
  @override
  Future<void> hapus(String kunci) async => isi.remove(kunci);
}
