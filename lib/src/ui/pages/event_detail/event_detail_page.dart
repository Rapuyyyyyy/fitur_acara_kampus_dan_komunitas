import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../data/event_models.dart';
import '../../widgets/registration_success_dialog.dart';
import 'tab_description.dart';
import 'tab_information.dart';
import 'tab_contact.dart';

class EventDetailPage extends StatefulWidget {
  final EventItem item;

  const EventDetailPage({
    super.key,
    required this.item,
  });

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _activeTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _activeTabIndex = _tabController.index;
        });
      } else if (_tabController.index != _activeTabIndex) {
        setState(() {
          _activeTabIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _formatDetailDate(DateTime d) {
    const days = [
      '',
      'Minggu',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu'
    ];
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];

    // In Indonesian/Dart, DateTime.weekday: 1=Mon, 7=Sun
    final dayIndex = d.weekday == 7 ? 1 : d.weekday + 1;
    final dayName = days[dayIndex];
    final monthName = months[d.month - 1];
    return '$dayName, ${d.day} $monthName ${d.year}';
  }

  String _formatDetailTime(EventItem item) {
    if (item.timeDisplay == '13.00') return '13.00 - 15.00';
    if (item.timeDisplay.contains('-')) return item.timeDisplay;
    return '${item.timeDisplay} - Selesai';
  }

  Widget _buildBanner(String url) {
    if (url.startsWith('assets/')) {
      return Image.asset(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _errorBanner(),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _errorBanner(),
    );
  }

  Widget _errorBanner() {
    return Container(
      color: const Color(0xFFF1F5F9),
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported_rounded,
        size: 40,
        color: Color(0xFF94A3B8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isFree = item.priceType == EventPriceType.free || item.price == 0;
    final currencyFormatter = NumberFormat('#,###', 'id_ID');

    final displayTitle = item.detailTitle ?? item.title;
    final displayDate = _formatDetailDate(item.start);
    final displayTime = _formatDetailTime(item);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: const Color(0xFF0D62BF),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Acara  Sekolah',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 48,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D62BF),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                await showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => RegistrationSuccessDialog(
                    dateText: item.successDateText ??
                        'hari Senin, 5 April 2025 Pukul 08.00',
                  ),
                );
              },
              child: const Text(
                'Daftar',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // White header container
            Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Banner Image
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: _buildBanner(item.bannerUrl),
                      ),
                    ),
                  ),

                  // Event Title, Speaker, Price, Date & Time
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayTitle,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E293B),
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.organizer,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Price
                        if (isFree)
                          const Text(
                            'Gratis',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF00A76F),
                            ),
                          )
                        else
                          Text(
                            'Rp ${currencyFormatter.format(item.price)}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0D62BF),
                            ),
                          ),
                        const SizedBox(height: 10),

                        // Date & Time row
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 15,
                                color: Color(0xFF64748B),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                displayDate,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF64748B),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Icon(
                                Icons.access_time_rounded,
                                size: 15,
                                color: Color(0xFF64748B),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                displayTime,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF64748B),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                    ),
                  ),

                  // TabBar
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Color(0xFFE2E8F0),
                          width: 1.0,
                        ),
                      ),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicatorColor: const Color(0xFF0D62BF),
                      indicatorWeight: 3,
                      labelColor: const Color(0xFF0D62BF),
                      unselectedLabelColor: const Color(0xFF64748B),
                      labelStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      onTap: (index) {
                        setState(() {
                          _activeTabIndex = index;
                        });
                      },
                      tabs: const [
                        Tab(text: 'Deskripsi'),
                        Tab(text: 'Informasi'),
                        Tab(text: 'Kontak'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Tab Content below TabBar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Builder(
                builder: (context) {
                  if (_activeTabIndex == 1) {
                    return InformationTab(
                      orderType: item.orderType ?? 'Online',
                      orderDate: item.orderDate ?? '11 April 2025',
                      orderTime: item.orderTime ?? '08.00 WIB',
                      location: item.eventLocation ?? item.location,
                      eventDate: item.eventDate ?? '5 April 2025',
                      eventTime: item.eventTime ?? '08.00 WIB',
                    );
                  } else if (_activeTabIndex == 2) {
                    return ContactTab(
                      picName: item.contactName ?? 'Abdul - Ketua Panitia',
                      phone: item.contactPhone ?? '0812345678910',
                      email: item.contactEmail ?? 'Abdul01@gmail.com',
                    );
                  }
                  return DescriptionTab(
                    description: item.description ??
                        'Webinar ini dirancang khusus untuk memberikan wawasan mendalam dan keterampilan praktis.',
                    benefits: item.benefits ?? const [],
                    additional: item.additionalInfo ?? const [],
                    additionalNote: item.additionalInfoNote,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
