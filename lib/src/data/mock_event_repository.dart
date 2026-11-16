import 'dart:async';
import 'event_models.dart';
import 'event_repository.dart';

class MockEventRepository implements EventRepository {
  final List<EventItem> _items = [
    // 1. Webinar UI/UX (Matches Image 1, 3, 4, 5)
    EventItem(
      id: 'e1',
      title: 'Strategi Interview UI/ UX',
      detailTitle: 'Webinar Tips Lolos Wawancara UI/UX',
      bannerUrl: 'assets/images/banner_webinar.png',
      sponsorLogoUrl: 'assets/images/logo_mknows_punchh.png',
      start: DateTime(2025, 4, 20, 13, 0),
      end: DateTime(2025, 4, 20, 15, 0),
      dateDisplay: 'Hari ini',
      timeDisplay: '13.00',
      location: 'Online',
      organizer: 'Dr. Blake Lambert',
      priceType: EventPriceType.free,
      originalPrice: 200000,
      price: 0,
      tags: [const EventTag('Workshop'), const EventTag('UI/UX')],
      recommended: true,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Gratis', 'Sertifikat', 'Acara Gratis'],
      scheduleCategory: 'Acara Minggu Ini',
      eventType: 'Workshop',
      locationCity: 'DKI Jakarta',
      university: 'Universitas Budi Luhur',
      description:
          'Webinar ini dirancang khusus untuk individu yang tertarik dalam karier di bidang desain UI/UX atau mereka yang ingin meningkatkan keterampilan wawancara mereka dalam konteks ini',
      benefits: const [
        'Sertifikat kursus pelatihan',
        'Opsi belajar mandiri yang efektif',
        'Video pelatihan dapat dipelajari kapan saja',
        'Tugas untuk melatih kemampuan',
        'Kuis dengan nilai',
        'Diskusi dengan mentor dan teman',
        'Belajar bicara di depan umum',
        'Kemampuan Menyampaikan Ide dengan Efektif',
      ],
      additionalInfo: const [
        'Harga Normal Rp 200.000',
        'Via Zoom',
        'Whatsapp: 62 821-2170-8023 (Julaiha)',
        'Email: support@ngampooz.com',
      ],
      additionalInfoNote:
          'Link Zoom akan diberikan ketika anda telah mendaftar melalui email!',
      orderType: 'Online',
      orderDate: '11 April 2025',
      orderTime: '08.00 WIB',
      eventLocation: 'Online',
      eventDate: '5 April 2025',
      eventTime: '08.00 WIB',
      contactName: 'Abdul - Ketua Panitia',
      contactPhone: '0812345678910',
      contactEmail: 'Abdul01@gmail.com',
      successDateText: 'hari Senin, 5 April 2025 Pukul 08.00',
    ),

    // 2. Festival Jajanan Bango (Matches Image 1)
    EventItem(
      id: 'e2',
      title: 'Festival Jajanan Bango',
      detailTitle: 'Festival Jajanan Bango 2025',
      bannerUrl: 'assets/images/banner_bango.png',
      sponsorLogoUrl: 'assets/images/logo_bango_sponsors.png',
      start: DateTime(2025, 3, 16, 7, 0),
      end: DateTime(2025, 3, 17, 21, 0),
      dateDisplay: '16-17 Maret 2025',
      timeDisplay: '07.00',
      location: 'Area Parkir Squash, GBK Jakarta',
      organizer: 'Kelezatan Asli',
      priceType: EventPriceType.free,
      originalPrice: 50000,
      price: 0,
      tags: [const EventTag('Food Fest'), const EventTag('Kuliner')],
      recommended: true,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Gratis', 'Acara Gratis'],
      scheduleCategory: 'Bulan Ini',
      eventType: 'Food Fest',
      locationCity: 'DKI Jakarta',
      university: 'Gunadarma',
      description:
          'Festival kuliner tahunan menyajikan beragam kuliner otentik nusantara lintas generasi dari penjuru Indonesia.',
      benefits: const [
        'Akses bebas ke area festival jajanan nusantara',
        'Voucher diskon kuliner mitra terpilih',
        'Live cooking demo dari chef legendaris',
        'Panggung musik & pertunjukan tradisional',
      ],
      additionalInfo: const [
        'Harga Normal Rp 50.000',
        'Area Parkir Squash, GBK Jakarta',
        'Whatsapp: 62 812-9876-5432 (Kurnia)',
        'Email: info@festivalbango.co.id',
      ],
      additionalInfoNote:
          'Tunjukkan e-tiket di meja registrasi pintu masuk area GBK.',
      orderType: 'Online',
      orderDate: '10 Maret 2025',
      orderTime: '09.00 WIB',
      eventLocation: 'Area Parkir Squash, GBK Jakarta',
      eventDate: '16-17 Maret 2025',
      eventTime: '07.00 WIB',
      contactName: 'Kurnia - Divisi Acara',
      contactPhone: '081298765432',
      contactEmail: 'kurnia@festivalbango.co.id',
      successDateText: 'hari Minggu, 16 Maret 2025 Pukul 07.00',
    ),

    // 3. Commucication Youth Expo 2025 (Matches Image 1)
    EventItem(
      id: 'e3',
      title: 'Commucication Youth Expo 2025',
      detailTitle: 'Communication Youth Expo 2025',
      bannerUrl: 'assets/images/banner_youth_expo.png',
      sponsorLogoUrl: 'assets/images/logo_youth_sponsors.png',
      start: DateTime(2025, 1, 10, 17, 0),
      end: DateTime(2025, 1, 12, 21, 0),
      dateDisplay: '10-12 Jan 2025',
      timeDisplay: '17.00',
      location: 'Bandung Convention Center',
      organizer: 'Communication Youth Community',
      priceType: EventPriceType.paid,
      price: 250000,
      tags: [const EventTag('Pameran'), const EventTag('Media')],
      recommended: false,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Berbayar', 'Sertifikat'],
      scheduleCategory: 'Bulan Depan',
      eventType: 'Pameran',
      locationCity: 'Jawa Barat',
      university: 'Telkom University',
      description:
          'Eksplorasi potensi dan kreativitas generasi muda dalam media komunikasi, broadcasting, dan konten digital interaktif.',
      benefits: const [
        'E-Sertifikat skala nasional',
        'Akses pameran media interaktif & workshop',
        'Sesi temu wicara eksklusif bersama praktisi media',
        'Goodie bag & merchandise eksklusif Youth Expo',
      ],
      additionalInfo: const [
        'Harga Tiket Rp 250.000',
        'Bandung Convention Center',
        'Whatsapp: 62 813-9876-1122 (Sarah)',
        'Email: contact@youthexpo.id',
      ],
      additionalInfoNote:
          'Tiket fisik dapat ditukarkan di booth registrasi sebelum acara dimulai.',
      orderType: 'Online',
      orderDate: '5 Januari 2025',
      orderTime: '10.00 WIB',
      eventLocation: 'Bandung Convention Center',
      eventDate: '10-12 Januari 2025',
      eventTime: '17.00 WIB',
      contactName: 'Sarah - Public Relations',
      contactPhone: '081398761122',
      contactEmail: 'sarah.pr@youthexpo.id',
      successDateText: 'hari Jumat, 10 Januari 2025 Pukul 17.00',
    ),

    // 4. Poliwangi Expo 2025 - Jobfair (Matches Image 1)
    EventItem(
      id: 'e4',
      title: 'Poliwangi Expo 2025 - Jobfair',
      detailTitle: 'Poliwangi Expo 2025 - Jobfair & Career Talk',
      bannerUrl: 'assets/images/banner_poliwangi.png',
      sponsorLogoUrl: 'assets/images/logo_mknows_punchh.png',
      start: DateTime(2025, 2, 10, 17, 0),
      end: DateTime(2025, 2, 12, 21, 0),
      dateDisplay: '10-12 Feb 2025',
      timeDisplay: '17.00',
      location: 'Auditorium Kampus',
      organizer: 'Poliwangi Career Center',
      priceType: EventPriceType.free,
      originalPrice: 100000,
      price: 0,
      tags: [const EventTag('Job Fair'), const EventTag('Karier')],
      recommended: false,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Gratis', 'Sertifikat', 'Acara Gratis'],
      scheduleCategory: 'Bulan Ini',
      eventType: 'Job Fair',
      locationCity: 'Jawa Barat',
      university: 'UNSIKA',
      description:
          'Temukan karier impianmu di sini! Diikuti oleh lebih dari 50 perusahaan terkemuka siap merekrut talenta terbaik.',
      benefits: const [
        'Walk-in interview on the spot',
        'Free resume & CV screening oleh HRD profesional',
        'Seminar persiapan karier & interview',
        'Akses portal lowongan kerja eksklusif',
      ],
      additionalInfo: const [
        'Harga Normal Rp 100.000',
        'Auditorium Kampus',
        'Whatsapp: 62 822-1234-5678 (Bima)',
        'Email: jobfair@poliwangi.ac.id',
      ],
      additionalInfoNote:
          'Bawa berkas CV dan kenakan pakaian formal rapi saat hadir.',
      orderType: 'Online',
      orderDate: '1 Februari 2025',
      orderTime: '08.00 WIB',
      eventLocation: 'Auditorium Kampus',
      eventDate: '10-12 Februari 2025',
      eventTime: '17.00 WIB',
      contactName: 'Bima - PIC Jobfair',
      contactPhone: '082212345678',
      contactEmail: 'bima@poliwangi.ac.id',
      successDateText: 'hari Senin, 10 Februari 2025 Pukul 17.00',
    ),

    // 5. Truevindo - JAKFEST 2025 (Matches Image 1)
    EventItem(
      id: 'e5',
      title: 'Truevindo - JAKFEST 2025',
      detailTitle: 'Truevindo - JAKFEST Music & Creative 2025',
      bannerUrl: 'assets/images/banner_jakfest.png',
      sponsorLogoUrl: 'assets/images/logo_mknows_punchh.png',
      start: DateTime(2025, 1, 10, 17, 0),
      end: DateTime(2025, 1, 12, 22, 0),
      dateDisplay: '10-12 Jan 2025',
      timeDisplay: '17.00',
      location: 'Plaza Monas Jakarta',
      organizer: 'Truevindo Production',
      priceType: EventPriceType.free,
      originalPrice: 100000,
      price: 0,
      tags: [const EventTag('Musik'), const EventTag('Bazar')],
      recommended: false,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Gratis', 'Acara Gratis'],
      scheduleCategory: 'Bulan Depan',
      eventType: 'Musik',
      locationCity: 'DKI Jakarta',
      university: 'UPI',
      description:
          'Festival seni pertunjukan, konser musik indie, serta pameran karya kreatif mahasiswa se-Jabodetabek.',
      benefits: const [
        'Akses festival area panggung musik',
        'Area kuliner dan tenant UMKM kampus',
        'Kesempatan memenangkan doorprize merchandise',
      ],
      additionalInfo: const [
        'Harga Normal Rp 100.000',
        'Plaza Monas Jakarta',
        'Whatsapp: 62 857-4321-9876 (Dian)',
        'Email: panitia@jakfest.id',
      ],
      additionalInfoNote:
          'E-tiket wajib di-scan sebelum memasuki gerbang utama area Monas.',
      orderType: 'Online',
      orderDate: '3 Januari 2025',
      orderTime: '10.00 WIB',
      eventLocation: 'Plaza Monas Jakarta',
      eventDate: '10-12 Januari 2025',
      eventTime: '17.00 WIB',
      contactName: 'Dian - Sekretariat Acara',
      contactPhone: '085743219876',
      contactEmail: 'dian@jakfest.id',
      successDateText: 'hari Senin, 10 Januari 2025 Pukul 17.00',
    ),

    // 6. Intensive Bootcamp Flutter & AI (for Bootcamp filter)
    EventItem(
      id: 'e6',
      title: 'Fullstack Flutter Bootcamp',
      detailTitle: 'Intensive Fullstack Flutter & Mobile AI',
      bannerUrl: 'assets/images/banner_webinar.png',
      sponsorLogoUrl: 'assets/images/logo_mknows_punchh.png',
      start: DateTime(2025, 5, 5, 9, 0),
      dateDisplay: '5-9 Mei 2025',
      timeDisplay: '09.00',
      location: 'Kota Bekasi',
      organizer: 'Dev Academy',
      priceType: EventPriceType.paid,
      price: 350000,
      tags: [const EventTag('Bootcamp'), const EventTag('Coding')],
      recommended: true,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Berbayar', 'Sertifikat'],
      scheduleCategory: 'Bulan Depan',
      eventType: 'Bootcamp',
      locationCity: 'Kota Bekasi',
      university: 'Universitas Budi Luhur',
      description:
          'Bootcamp intensif 5 hari menguasai arsitektur BLoC, state management, dan integrasi backend modern.',
      benefits: const [
        'Sertifikat kelulusan industri',
        'Portfolio aplikasi siap kerja',
        'Mentoring 1-on-1 dengan Senior Engineer',
      ],
      additionalInfo: const [
        'Harga Tiket Rp 350.000',
        'Lab Komputer Budi Luhur & Online via Zoom',
        'Email: info@devacademy.id',
      ],
      orderType: 'Online',
      orderDate: '1 Mei 2025',
      orderTime: '08.00 WIB',
      eventLocation: 'Kota Bekasi',
      eventDate: '5-9 Mei 2025',
      eventTime: '09.00 WIB',
      contactName: 'Rian - Koordinator Bootcamp',
      contactPhone: '081233445566',
      contactEmail: 'rian@devacademy.id',
      successDateText: 'hari Senin, 5 Mei 2025 Pukul 09.00',
    ),

    // 7. National UI/UX Competition (for Kompetisi filter)
    EventItem(
      id: 'e7',
      title: 'National UX Design Competition',
      detailTitle: 'National UX Design Competition 2025',
      bannerUrl: 'assets/images/banner_youth_expo.png',
      sponsorLogoUrl: 'assets/images/logo_youth_sponsors.png',
      start: DateTime(2025, 4, 18, 10, 0),
      dateDisplay: '18-20 April 2025',
      timeDisplay: '10.00',
      location: 'Kab. Tangerang',
      organizer: 'HIMASISFO',
      priceType: EventPriceType.free,
      originalPrice: 150000,
      price: 0,
      tags: [const EventTag('Kompetisi'), const EventTag('Desain')],
      recommended: false,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Gratis', 'Sertifikat', 'Acara Gratis'],
      scheduleCategory: 'Acara Minggu Ini',
      eventType: 'Kompetisi',
      locationCity: 'Kab. Tangerang',
      university: 'Gunadarma',
      description:
          'Ajang kompetisi desain antarmuka pengguna berskala nasional bertema Social Impact Innovation.',
      benefits: const [
        'Total hadiah 25 Juta Rupiah',
        'Sertifikat finalis nasional',
        'Networking dengan juri praktisi industri',
      ],
      additionalInfo: const [
        'Pendaftaran Gratis',
        'Kampus Tangerang & Online',
        'Email: kompetisi@himasisfo.or.id',
      ],
      orderType: 'Online',
      orderDate: '10 April 2025',
      orderTime: '10.00 WIB',
      eventLocation: 'Kab. Tangerang',
      eventDate: '18-20 April 2025',
      eventTime: '10.00 WIB',
      contactName: 'Fajar - Ketua Pelaksana',
      contactPhone: '085712349988',
      contactEmail: 'fajar@himasisfo.or.id',
      successDateText: 'hari Jumat, 18 April 2025 Pukul 10.00',
    ),

    // 8. Creative Bazaar (for Bazar filter & Jawa Tengah)
    EventItem(
      id: 'e8',
      title: 'Bazar Seni & Kreativitas Mahasiswa',
      detailTitle: 'Bazar Seni Mahasiswa Se-Jawa Tengah',
      bannerUrl: 'assets/images/banner_jakfest.png',
      sponsorLogoUrl: 'assets/images/logo_bango_sponsors.png',
      start: DateTime(2025, 3, 28, 9, 0),
      dateDisplay: '28-30 Maret 2025',
      timeDisplay: '09.00',
      location: 'Jawa Tengah',
      organizer: 'UKM Seni & Kreativitas',
      priceType: EventPriceType.free,
      originalPrice: 25000,
      price: 0,
      tags: [const EventTag('Bazar'), const EventTag('Seni')],
      recommended: false,
      feed: EventFeed.kampus,
      categories: const ['Event', 'Gratis', 'Acara Gratis'],
      scheduleCategory: 'Bulan Ini',
      eventType: 'Bazar',
      locationCity: 'Jawa Tengah',
      university: 'UPI',
      description:
          'Pameran karya kerajinan tangan, lukisan, fashion recycle, dan aneka kuliner lokal karya mahasiswa.',
      benefits: const [
        'Akses bebas ke seluruh stan pameran',
        'Live acoustic music session',
        'Workshop kriya gratis setiap sore',
      ],
      additionalInfo: const [
        'Tiket Masuk Gratis',
        'Alun-alun Seni Kampus',
        'Email: senikreatif@kampus.id',
      ],
      orderType: 'Online',
      orderDate: '20 Maret 2025',
      orderTime: '08.00 WIB',
      eventLocation: 'Jawa Tengah',
      eventDate: '28-30 Maret 2025',
      eventTime: '09.00 WIB',
      contactName: 'Maya - Humas Bazar',
      contactPhone: '089912345678',
      contactEmail: 'maya@senikreatif.id',
      successDateText: 'hari Jumat, 28 Maret 2025 Pukul 09.00',
    ),
  ];

  @override
  Future<List<EventItem>> fetchEvents({
    String query = '',
    String category = 'Semua',
    String schedule = 'Semua',
    String eventType = 'Semua',
    String location = 'Semua',
    String university = 'Semua',
    EventFeed? feed,
  }) async {
    // Artificial small delay for realistic smooth loading
    await Future.delayed(const Duration(milliseconds: 150));
    final q = query.trim().toLowerCase();

    return _items.where((e) {
      // 1. Text Query Filter
      if (q.isNotEmpty) {
        final matchTitle = e.title.toLowerCase().contains(q);
        final matchOrganizer = e.organizer.toLowerCase().contains(q);
        final matchLocation = e.location.toLowerCase().contains(q);
        final matchType = e.eventType.toLowerCase().contains(q);
        if (!matchTitle && !matchOrganizer && !matchLocation && !matchType) {
          return false;
        }
      }

      // 2. Feed filter
      if (feed != null && e.feed != feed) {
        return false;
      }

      // 3. Category Filter
      // Options in screenshot: 'Event', 'Gratis', 'Berbayar', 'Sertifikat'
      if (category != 'Semua' && category.isNotEmpty) {
        final catLower = category.toLowerCase();
        if (catLower == 'gratis') {
          if (e.priceType != EventPriceType.free) return false;
        } else if (catLower == 'berbayar') {
          if (e.priceType != EventPriceType.paid) return false;
        } else if (catLower == 'sertifikat') {
          final hasCert = e.categories.any((c) => c.toLowerCase() == 'sertifikat') ||
              (e.benefits?.any((b) => b.toLowerCase().contains('sertifikat')) ?? false);
          if (!hasCert) return false;
        } else if (catLower == 'event') {
          // All are events
        } else {
          final match = e.categories.any((c) => c.toLowerCase() == catLower);
          if (!match) return false;
        }
      }

      // 4. Schedule Filter
      // Options in screenshot: 'Acara Minggu Ini', 'Bulan Ini', 'Bulan Depan'
      if (schedule != 'Semua' && schedule.isNotEmpty) {
        final sLower = schedule.toLowerCase();
        if (sLower.contains('minggu') && !e.scheduleCategory.toLowerCase().contains('minggu')) {
          return false;
        }
        if (sLower == 'bulan ini' && e.scheduleCategory.toLowerCase() != 'bulan ini') {
          return false;
        }
        if (sLower == 'bulan depan' && e.scheduleCategory.toLowerCase() != 'bulan depan') {
          return false;
        }
      }

      // 5. Event Type Filter
      // Options in screenshot: 'Rekomendasi', 'Workshop', 'Bootcamp', 'Pameran', 'Bazar', 'Musik', 'Kompetisi', 'Job Fair', 'Food Fest', 'Acara Gratis'
      if (eventType != 'Semua' && eventType.isNotEmpty) {
        final tLower = eventType.toLowerCase();
        if (tLower == 'rekomendasi') {
          if (!e.recommended) return false;
        } else if (tLower == 'acara gratis') {
          if (e.priceType != EventPriceType.free) return false;
        } else {
          if (e.eventType.toLowerCase() != tLower) return false;
        }
      }

      // 6. Location Filter (Provinsi, Kabupaten, Kota OR Universitas)
      // Options: 'Kab. Tangerang', 'Kota Bekasi', 'DKI Jakarta', 'Jawa Barat', 'Jawa Tengah'
      if (location != 'Semua' && location.isNotEmpty) {
        final locLower = location.toLowerCase();
        final matchCity = e.locationCity.toLowerCase() == locLower ||
            e.location.toLowerCase().contains(locLower);
        final matchUni = e.university.toLowerCase() == locLower;
        if (!matchCity && !matchUni) return false;
      }

      // 7. University Filter (if passed separately)
      if (university != 'Semua' && university.isNotEmpty) {
        if (e.university.toLowerCase() != university.toLowerCase()) return false;
      }

      return true;
    }).toList();
  }
}
