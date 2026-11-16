import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_dan_acara/kampus_dan_acara.dart';
import 'package:kampus_dan_acara/main.dart';

void main() {
  group('MockEventRepository Tests', () {
    final repo = MockEventRepository();

    test('fetchEvents returns list of items', () async {
      final items = await repo.fetchEvents();
      expect(items.isNotEmpty, true);
      expect(items.any((e) => e.title.contains('Strategi Interview UI/ UX')), true);
      expect(items.any((e) => e.title.contains('Festival Jajanan Bango')), true);
    });

    test('search query filters items', () async {
      final items = await repo.fetchEvents(query: 'Bango');
      expect(items.length, 1);
      expect(items.first.title, 'Festival Jajanan Bango');
    });

    test('category filter Gratis', () async {
      final items = await repo.fetchEvents(category: 'Gratis');
      expect(items.every((e) => e.priceType == EventPriceType.free), true);
    });

    test('category filter Berbayar', () async {
      final items = await repo.fetchEvents(category: 'Berbayar');
      expect(items.every((e) => e.priceType == EventPriceType.paid), true);
    });

    test('eventType filter Workshop', () async {
      final items = await repo.fetchEvents(eventType: 'Workshop');
      expect(items.every((e) => e.eventType.toLowerCase() == 'workshop'), true);
    });

    test('location filter DKI Jakarta', () async {
      final items = await repo.fetchEvents(location: 'DKI Jakarta');
      expect(items.isNotEmpty, true);
      expect(items.every((e) => e.locationCity == 'DKI Jakarta'), true);
    });
  });

  group('EventsHomePage & Navigation Widget Tests', () {
    testWidgets('Renders Acara Sekolah home page with search and sections',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 950);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Check AppBar
      expect(find.text('Acara  Sekolah'), findsOneWidget);

      // Check Search bar placeholder
      expect(find.text('Cari Acara Unik'), findsOneWidget);

      // Check Filter Bar elements
      expect(find.byIcon(Icons.tune_rounded), findsOneWidget);
      expect(find.text('Kategori'), findsOneWidget);
      expect(find.text('Jadwal'), findsOneWidget);
      expect(find.text('Jenis Acara'), findsOneWidget);

      // Check Section Headers
      expect(find.text('Rekomendasi'), findsOneWidget);
      expect(find.text('Semua Acara'), findsOneWidget);

      // Check items from screenshot exist
      expect(find.textContaining('Strategi Interview UI/ UX'), findsWidgets);
      expect(find.textContaining('Festival Jajanan Bango'), findsWidgets);
    });

    testWidgets('Tapping filter tune icon opens FilterSheet modal',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 950);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap tune icon
      await tester.tap(find.byIcon(Icons.tune_rounded));
      await tester.pumpAndSettle();

      // Filter sheet modal is open
      expect(find.text('Filter'), findsOneWidget);
      expect(find.text('Kategori'), findsWidgets);
      expect(find.text('Jadwal'), findsWidgets);
      expect(find.text('Jenis Acara'), findsWidgets);
      expect(find.text('Lokasi'), findsOneWidget);
      expect(find.text('Provinsi, Kabupaten, Kota'), findsOneWidget);
      expect(find.text('Universitas'), findsOneWidget);

      // Check chips exist
      expect(find.text('Event'), findsOneWidget);
      expect(find.text('Gratis'), findsWidgets);
      expect(find.text('Berbayar'), findsOneWidget);
      expect(find.text('Sertifikat'), findsOneWidget);
      expect(find.text('Acara Minggu Ini'), findsOneWidget);
      expect(find.text('Bulan Ini'), findsOneWidget);
      expect(find.text('Bulan Depan'), findsOneWidget);
      expect(find.text('Workshop'), findsOneWidget);
      expect(find.text('Food Fest'), findsOneWidget);
      expect(find.text('DKI Jakarta'), findsOneWidget);
      expect(find.text('Universitas Budi Luhur'), findsOneWidget);

      // Tap Close button
      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pumpAndSettle();

      // Modal closed
      expect(find.text('Provinsi, Kabupaten, Kota'), findsNothing);
    });

    testWidgets('Tapping event card opens EventDetailPage with tabs and registration',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(420, 950);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Find first card in Rekomendasi and tap it
      final firstCard = find.textContaining('Strategi Interview UI/ UX').first;
      await tester.tap(firstCard);
      await tester.pumpAndSettle();

      // Event detail page opened
      expect(find.text('Acara  Sekolah'), findsOneWidget);
      expect(find.text('Webinar Tips Lolos Wawancara UI/UX'), findsOneWidget);
      expect(find.text('Dr. Blake Lambert'), findsOneWidget);
      expect(find.text('Gratis'), findsOneWidget);

      // Tabs exist
      expect(find.text('Deskripsi'), findsOneWidget);
      expect(find.text('Informasi'), findsOneWidget);
      expect(find.text('Kontak'), findsOneWidget);

      // Deskripsi content
      expect(find.text('Deskripsi Acara'), findsOneWidget);
      expect(find.text('Apa yang kamu dapat?'), findsOneWidget);
      expect(find.text('Sertifikat kursus pelatihan'), findsOneWidget);
      expect(find.text('Informasi Tambahan'), findsOneWidget);

      // Switch to Informasi tab
      await tester.tap(find.text('Informasi'));
      await tester.pumpAndSettle();

      expect(find.text('Detail Acara'), findsOneWidget);
      expect(find.text('Pemesanan Tiket'), findsWidgets);
      expect(find.text('Acara'), findsOneWidget);
      expect(find.text('Online'), findsWidgets);
      expect(find.text('11 April 2025'), findsOneWidget);
      expect(find.text('5 April 2025'), findsOneWidget);

      // Switch to Kontak tab
      await tester.tap(find.text('Kontak'));
      await tester.pumpAndSettle();

      expect(find.text('Abdul - Ketua Panitia'), findsOneWidget);
      expect(find.text('0812345678910'), findsOneWidget);
      expect(find.text('Abdul01@gmail.com'), findsOneWidget);

      // Tap "Daftar" button
      await tester.tap(find.text('Daftar'));
      await tester.pumpAndSettle();

      // Registration Success Dialog appears!
      expect(find.text('Kamu Berhasil Mendaftar!'), findsOneWidget);
      expect(find.textContaining('hari Senin, 5 April 2025 Pukul 08.00'), findsOneWidget);
      expect(find.text('Selesai'), findsOneWidget);

      // Tap "Selesai" button
      await tester.tap(find.text('Selesai'));
      await tester.pumpAndSettle();

      // Dialog is dismissed
      expect(find.text('Kamu Berhasil Mendaftar!'), findsNothing);
    });
  });
}
