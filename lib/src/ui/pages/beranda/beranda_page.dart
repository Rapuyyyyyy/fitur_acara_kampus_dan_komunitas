import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import '../../../bloc/event_list_bloc.dart';
import '../events_home_page.dart';
import '../../../data/event_models.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Beranda',
            style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          // Hero / gambar atas (boleh ganti AssetImage jika punya file sendiri)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 16 / 8,
              child: Image.network(
                'https://images.unsplash.com/photo-1523580846011-d3a5bc25702b?q=80&w=1600&auto=format&fit=crop',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            'Portal Acara Kampus & Komunitas',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Cari info acara kampus/komunitas dalam satu tempat: '
            'kalender akademik, beasiswa, seminar, workshop, bootcamp, '
            'lomba, volunteer, hingga expo.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.hintColor,
            ),
          ),
          const SizedBox(height: 20),

          // Tombol menuju feed Kampus
          _ActionCard(
            leading: const Icon(Icons.school_rounded, size: 28),
            title: 'Acara Kampus',
            subtitle: 'Semua event dari kampus di Indonesia',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const EventsHomePage(
                    // ⬇️ ini sudah kamu miliki di EventsHomePage
                    initialFeed: EventFeed.kampus,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),

          // Tombol menuju feed Komunitas
          _ActionCard(
            leading: const Icon(Icons.groups_rounded, size: 28),
            title: 'Acara Komunitas',
            subtitle: 'Event komunitas & organisasi mahasiswa',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const EventsHomePage(
                    initialFeed: EventFeed.komunitas,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withValues(alpha: .06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: theme.colorScheme.primary.withValues(alpha: .10),
              child: DefaultTextStyle(style: const TextStyle(), child: leading),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      )),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.hintColor,
                      )),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
