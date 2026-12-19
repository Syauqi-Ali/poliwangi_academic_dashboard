import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service penyimpanan aman untuk rahasia (token, kunci).
///
/// Bentuknya sama dengan `ServiceLokal`, tetapi tipenya sengaja terpisah:
/// rahasia hanya lewat service ini (Keychain di iOS dan macOS, Android
/// Keystore di Android), tidak pernah lewat `shared_preferences`.
abstract interface class ServiceAman {
  Future<String?> baca(String kunci);
  Future<void> tulis(String kunci, String nilai);
  Future<void> hapus(String kunci);
}

/// Implementasi nyata memakai `flutter_secure_storage`.
class ServiceAmanPlatform implements ServiceAman {
  final FlutterSecureStorage _penyimpanan;

  const ServiceAmanPlatform([this._penyimpanan = const FlutterSecureStorage()]);

  @override
  Future<String?> baca(String kunci) => _penyimpanan.read(key: kunci);

  @override
  Future<void> tulis(String kunci, String nilai) =>
      _penyimpanan.write(key: kunci, value: nilai);

  @override
  Future<void> hapus(String kunci) => _penyimpanan.delete(key: kunci);
}
