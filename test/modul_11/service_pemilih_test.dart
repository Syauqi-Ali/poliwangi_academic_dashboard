import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_11/data/service_tugas.dart';
import 'package:poliwangi_academic_dashboard/modul_11/main.dart';

void main() {
  test(
    'SUMBER memilih service tiga, fixture, atau simulasi sebagai default',
    () {
      expect(pilihService('tiga'), isA<ServiceTiga>());
      expect(pilihService('fixture'), isA<ServiceFixture>());
      expect(pilihService(''), isA<ServiceSimulasi>());
    },
  );
}
