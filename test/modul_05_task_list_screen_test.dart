import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_05/models/task.dart';
import 'package:poliwangi_academic_dashboard/modul_05/screens/task_list_screen.dart';
import 'package:poliwangi_academic_dashboard/modul_05/services/task_storage.dart';

class _FailingTaskStorage extends TaskStorage {
  @override
  Future<List<Task>> muat() async {
    throw const FormatException('Gagal membaca data tugas');
  }

  @override
  Future<void> simpan(List<Task> tugas) async {}
}

class _EmptyTaskStorage extends TaskStorage {
  @override
  Future<List<Task>> muat() async => <Task>[];

  @override
  Future<void> simpan(List<Task> tugas) async {}
}

class _SeededTaskStorage extends TaskStorage {
  _SeededTaskStorage(this.initialTasks);

  List<Task> initialTasks;

  @override
  Future<List<Task>> muat() async =>
      List<Task>.from(initialTasks, growable: true);

  @override
  Future<void> simpan(List<Task> tugas) async {
    initialTasks = List<Task>.from(tugas, growable: true);
  }
}

void main() {
  testWidgets('menampilkan kondisi data kosong ketika daftar tugas kosong', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: TaskListScreen(storage: _EmptyTaskStorage())),
    );

    await tester.pumpAndSettle();

    expect(find.text('Belum ada tugas'), findsOneWidget);
  });

  testWidgets('menampilkan pesan gagal saat data gagal dimuat', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: TaskListScreen(storage: _FailingTaskStorage())),
    );

    await tester.pumpAndSettle();

    expect(find.textContaining('Gagal memuat data tugas'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);
  });

  testWidgets('dapat menambah dan menghapus tugas', (
    WidgetTester tester,
  ) async {
    final List<Task> tasks = <Task>[
      const Task(
        id: 't-1',
        title: 'Menyelesaikan modul 05',
        course: 'Pemrograman Mobile',
        createdAt: '2026-09-27',
      ),
    ];

    final _SeededTaskStorage storage = _SeededTaskStorage(tasks);

    await tester.pumpWidget(
      MaterialApp(home: TaskListScreen(storage: storage)),
    );

    await tester.pumpAndSettle();
    expect(find.text('Menyelesaikan modul 05'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey<String>('field_Kode Mata Kuliah')),
      'TRPL504',
    );
    await tester.enterText(
      find.byKey(const ValueKey<String>('field_Nama Mata Kuliah')),
      'Belajar state management',
    );
    await tester.enterText(
      find.byKey(const ValueKey<String>('field_Dosen Pengampu')),
      'Dosen Spesialis Security',
    );
    await tester.enterText(
      find.byKey(const ValueKey<String>('field_Bobot SKS (1 - 6)')),
      '3',
    );
    await tester.tap(find.text('Simpan ke KRS'));
    await tester.pumpAndSettle();

    expect(find.text('Belajar state management'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    expect(find.text('Belajar state management'), findsNothing);
  });
}
