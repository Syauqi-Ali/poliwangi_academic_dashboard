import 'package:geolocator/geolocator.dart';

/// Service lokasi: pembungkus tipis atas plugin `geolocator`, tanpa state
/// dan tanpa logika keputusan. Pengujian menggantinya dengan fake.
abstract interface class ServiceLokasi {
  Future<bool> layananAktif();
  Future<LocationPermission> cekIzin();
  Future<LocationPermission> mintaIzin();
  Future<({double lintang, double bujur})> posisi();
  Future<void> bukaPengaturanAplikasi();
  Future<void> bukaPengaturanLokasi();
}

/// Implementasi nyata berbasis `Geolocator`.
class ServiceGeolocator implements ServiceLokasi {
  const ServiceGeolocator();

  @override
  Future<bool> layananAktif() => Geolocator.isLocationServiceEnabled();

  @override
  Future<LocationPermission> cekIzin() => Geolocator.checkPermission();

  @override
  Future<LocationPermission> mintaIzin() => Geolocator.requestPermission();

  @override
  Future<({double lintang, double bujur})> posisi() async {
    final p = await Geolocator.getCurrentPosition();
    return (lintang: p.latitude, bujur: p.longitude);
  }

  @override
  Future<void> bukaPengaturanAplikasi() async {
    await Geolocator.openAppSettings();
  }

  @override
  Future<void> bukaPengaturanLokasi() async {
    await Geolocator.openLocationSettings();
  }
}
