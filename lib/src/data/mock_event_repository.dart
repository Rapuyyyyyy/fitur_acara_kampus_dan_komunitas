// lib/src/data/mock_event_repository.dart
import 'dart:async';
import 'event_models.dart';
import 'event_repository.dart';

class MockEventRepository implements EventRepository {
  final _items = <EventItem>[
    // ---------------- KAMPUS ----------------
    EventItem(
      id: 'k1',
      feed: EventFeed.kampus,
      title: 'LKTI Nasional 2025',
      organizer: 'BEM Fakultas Sains',
      bannerUrl:
          'https://images.unsplash.com/photo-1523580846011-d3a5bc25702b?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 4, 12, 9),
      location: 'Aula Kampus',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Akademik', icon: '📚')],
      recommended: true,
      description: 'Kompetisi karya tulis ilmiah tingkat nasional.',
      benefits: ['E-sertifikat', 'Hadiah uang tunai', 'Relasi riset'],
      additionalInfo: ['Full offline', 'Tersedia coaching'],
      contactName: 'Sekretariat Panitia',
      contactPhone: '08123-456-789',
      contactEmail: 'lkti@kampus.ac.id',
    ),
    EventItem(
      id: 'k2',
      feed: EventFeed.kampus,
      title: 'Career Fair & Job Expo',
      organizer: 'CDC Universitas',
      bannerUrl:
          'https://images.unsplash.com/photo-1551836022-d5d88e9218df?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 5, 22, 10),
      location: 'Hall Utama',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Karier', icon: '💼')],
      recommended: true,
    ),
    EventItem(
      id: 'k3',
      feed: EventFeed.kampus,
      title: 'Kuliah Umum: AI & Masyarakat',
      organizer: 'Fakultas Teknik',
      bannerUrl:
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 3, 5, 13),
      location: 'Auditorium',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Seminar', icon: '🧠')],
    ),
    EventItem(
      id: 'k4',
      feed: EventFeed.kampus,
      title: 'Pentas Seni Kampus',
      organizer: 'UKM Seni',
      bannerUrl:
          'https://images.unsplash.com/photo-1483412033650-1015ddeb83d1?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 6, 18, 19),
      location: 'Lapangan',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Kesenian', icon: '🎭')],
    ),
    EventItem(
      id: 'k5',
      feed: EventFeed.kampus,
      title: 'Turnamen Futsal Antar Fakultas',
      organizer: 'BAPOMI Kampus',
      bannerUrl:
          'https://images.unsplash.com/photo-1517649763962-0c623066013b?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 7, 2, 8),
      location: 'Gelanggang',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Olahraga', icon: '💪')],
    ),

    // ---------------- KOMUNITAS ----------------
    EventItem(
      id: 'c1',
      feed: EventFeed.komunitas,
      title: 'Hackathon Weekend',
      organizer: 'GDSC City',
      bannerUrl:
          'https://images.unsplash.com/photo-1550439062-609e1531270e?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 4, 27, 9),
      end: DateTime(DateTime.now().year, 4, 28, 18),
      location: 'Coworking Space',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Teknologi', icon: '🎮')],
      recommended: true,
    ),
    EventItem(
      id: 'c2',
      feed: EventFeed.komunitas,
      title: 'Bakti Sosial & Donor Darah',
      organizer: 'Komunitas Peduli Sesama',
      bannerUrl:
          'https://images.unsplash.com/photo-1519681393784-d120267933ba?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 5, 10, 8),
      location: 'Balai RW',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Sosial', icon: '💬')],
    ),
    EventItem(
      id: 'c3',
      feed: EventFeed.komunitas,
      title: 'Food Fest & Night Market',
      organizer: 'Komunitas Kuliner',
      bannerUrl:
          'https://images.unsplash.com/photo-1543352634-8730c11e1dc7?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 9, 12, 17),
      location: 'Alun-alun Kota',
      priceType: EventPriceType.free,
      price: 0,
      tags: [EventTag('Malam', icon: '🌙'), EventTag('Hiburan', icon: '🎉')],
    ),
    EventItem(
      id: 'c4',
      feed: EventFeed.komunitas,
      title: 'Startup Pitching Day',
      organizer: 'Komunitas Wirausaha Muda',
      bannerUrl:
          'https://images.unsplash.com/photo-1551836022-d5d88e9218df?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 8, 23, 14),
      location: 'Tech Hub',
      priceType: EventPriceType.paid,
      price: 100000,
      tags: [EventTag('Entrepreneurship', icon: '🌏')],
    ),
    EventItem(
      id: 'c5',
      feed: EventFeed.komunitas,
      title: 'Stand-Up Comedy Night',
      organizer: 'Open Mic Community',
      bannerUrl:
          'https://images.unsplash.com/photo-1487180144351-b8472da7d491?q=80&w=1600&auto=format&fit=crop',
      start: DateTime(DateTime.now().year, 6, 7, 19),
      location: 'Kafe Kampus',
      priceType: EventPriceType.paid,
      price: 50000,
      tags: [EventTag('Hiburan', icon: '🎉')],
    ),
  ];

  @override
  Future<List<EventItem>> fetchEvents({
    String query = '',
    String category = 'Semua',
    String schedule = 'Semua',
    String eventType = 'Semua',
    String location = 'Semua',
    EventFeed? feed, // <— BARU
  }) async {
    await Future.delayed(const Duration(milliseconds: 450));
    final q = query.toLowerCase();
    final now = DateTime.now();

    return _items.where((e) {
      // Query
      final matchesQuery = q.isEmpty ||
          e.title.toLowerCase().contains(q) ||
          e.organizer.toLowerCase().contains(q);

      // Feed (kampus / komunitas)
      final matchesFeed = feed == null || e.feed == feed;

      // Kategori -> pakai label tag persis
      final matchesCategory = category == 'Semua' ||
          e.tags.any((t) => t.label.toLowerCase() == category.toLowerCase());

      // Jadwal
      bool matchesSchedule = true;
      if (schedule == 'Hari ini') {
        matchesSchedule = e.start.year == now.year &&
            e.start.month == now.month &&
            e.start.day == now.day;
      } else if (schedule == 'Minggu ini') {
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
        final endOfWeek = startOfWeek.add(const Duration(days: 6));
        matchesSchedule = (e.start.isAfter(startOfWeek) ||
                _isSameDay(e.start, startOfWeek)) &&
            (e.start.isBefore(endOfWeek.add(const Duration(days: 1))));
      }

      // (eventType/location kamu bisa lanjutkan sesuai kebutuhan)
      return matchesQuery && matchesFeed && matchesCategory && matchesSchedule;
    }).toList();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
