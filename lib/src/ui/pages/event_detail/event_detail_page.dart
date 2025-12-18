import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/event_models.dart';
import '../../widgets/registration_success_dialog.dart';
import 'tab_description.dart';
import 'tab_information.dart';
import 'tab_contact.dart';

class EventDetailPage extends StatelessWidget {
  final EventItem item;
  const EventDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFree = item.priceType == EventPriceType.free;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: theme.colorScheme.primary,
          centerTitle: true,
          title: const Text('Acara Kampus'),
        ),

        // CTA fixed
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  // Tampilkan dialog popup sukses
                  await showDialog(
                    context: context,
                    barrierDismissible: false, // biar harus klik “Selesai”
                    builder: (_) => RegistrationSuccessDialog(
                      when: item.start,
                      illustration: 'assets/images/success.png', // opsional
                    ),
                  );
                },
                child: const Text('Daftar'),
              ),
            ),
          ),
        ),

        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            // 1) Banner di bawah AppBar (bukan SliverAppBar)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.network(
                      item.bannerUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          color: Colors.black12,
                          child: const Icon(Icons.image_not_supported)),
                    ),
                  ),
                ),
              ),
            ),

            // 2) SEKAT: kartu putih overlap sedikit dengan banner + shadow
            SliverToBoxAdapter(
              child: Transform.translate(
                offset: const Offset(0, -14),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.06),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: _HeaderCard(item: item, isFree: isFree),
                ),
              ),
            ),

            // 3) TabBar pinned dengan garis tipis di bawah
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabHeaderDelegate(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: const TabBar(
                        tabs: [
                          Tab(text: 'Deskripsi'),
                          Tab(text: 'Informasi'),
                          Tab(text: 'Kontak'),
                        ],
                      ),
                    ),
                    Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.black.withOpacity(.06)),
                  ],
                ),
              ),
            ),
          ],

          // 4) Konten tab — biar tab yg scroll, bukan wrappernya
          body: TabBarView(
            children: [
              DescriptionTab(
                description: item.description ?? 'Deskripsi belum tersedia.',
                benefits: item.benefits ?? const [],
                additional: item.additionalInfo ?? const [],
              ),
              InformationTab(
                orderType: item.orderType ??
                    (item.location.toLowerCase().contains('online')
                        ? 'Online'
                        : 'Offline'),
                location: item.location,
                date: _dateFull(item.start),
                time: '${item.start.hour.toString().padLeft(2, '0')}:00 WIB',
              ),
              ContactTab(
                picName: item.contactName ?? 'Panitia',
                phone: item.contactPhone ?? '-',
                email: item.contactEmail ?? '-',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // helper tanggal (pakai punyamu)
  String _dateFull(DateTime d) => '${d.day.toString().padLeft(2, '0')} '
      '${[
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
      ][d.month - 1]} ${d.year}';
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.item, required this.isFree});
  final EventItem item;
  final bool isFree;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String hhmm(DateTime d) =>
        '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

    final dateLine = '${[
      '',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ][item.start.weekday]}, '
        '${item.start.day} ${[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des'
    ][item.start.month - 1]} ${item.start.year}   •   '
        '${item.end == null ? hhmm(item.start) : '${hhmm(item.start)} – ${hhmm(item.end!)}'}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.title,
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(item.organizer,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor)),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: (isFree ? Colors.green : Colors.orange).withOpacity(.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(isFree ? 'Gratis' : 'Berbayar',
                  style: TextStyle(
                    color: isFree ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.w700,
                  )),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.event, size: 16),
            const SizedBox(width: 6),
            Text(dateLine, style: theme.textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}

class _TabHeaderDelegate extends SliverPersistentHeaderDelegate {
  _TabHeaderDelegate({required this.child});
  final Widget child;

  @override
  double get minExtent => kTextTabBarHeight + 1; // + divider
  @override
  double get maxExtent => kTextTabBarHeight + 1;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _TabHeaderDelegate oldDelegate) =>
      oldDelegate.child != child;
}
