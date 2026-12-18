import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:state_flutter/data/dummy_data.dart';
import 'package:state_flutter/main.dart';

void main() {
  group('ProfilePage', () {
    testWidgets('menampilkan nama, bio, dan semua proyek', (tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text(defaultProfile.name), findsOneWidget);
      expect(find.text(defaultProfile.bio), findsOneWidget);
      for (final project in dummyProjects) {
        expect(find.text(project.title), findsOneWidget);
      }
    });

    testWidgets('mengetuk proyek membuka halaman detail', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.tap(find.text(dummyProjects.first.title));
      await tester.pumpAndSettle();

      expect(find.text(dummyProjects.first.description), findsOneWidget);
      expect(find.text('Kembali'), findsOneWidget);
    });
  });

  group('EditProfilePage', () {
    testWidgets('menyimpan nama baru memperbarui profil', (tester) async {
      await tester.pumpWidget(const MyApp());

      await tester.tap(find.byIcon(Icons.edit));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).first, 'Nama Baru');
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(find.text('Nama Baru'), findsOneWidget);
      expect(find.text(defaultProfile.name), findsNothing);
    });

    testWidgets('nama kosong menampilkan pesan error dan tidak menyimpan', (
      tester,
    ) async {
      await tester.pumpWidget(const MyApp());

      await tester.tap(find.byIcon(Icons.edit));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).first, '');
      await tester.tap(find.text('Simpan'));
      await tester.pump();

      expect(find.text('Nama tidak boleh kosong'), findsOneWidget);
      expect(find.text('Edit Profil'), findsOneWidget);
    });
  });
}
