import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../kampus_dan_acara.dart';
import '../../data/mock_event_repository.dart';
import '../widgets/section_header.dart';
import '../widgets/event_card.dart';
import '../widgets/event_grid_card.dart';
import '../widgets/filter_bar.dart';
import '../pages/event_detail/event_detail_page.dart';

import '../../bloc/event_list_bloc.dart';
import '../../bloc/event_list_event.dart';
import '../../bloc/event_list_state.dart';

class EventsHomePage extends StatelessWidget {
  final EventRepository? repository;
  final EventFeed initialFeed;

  const EventsHomePage({
    super.key,
    this.repository,
    this.initialFeed = EventFeed.kampus,
  });

  @override
  Widget build(BuildContext context) {
    final repo = repository ?? MockEventRepository();

    return BlocProvider(
      create: (_) => EventListBloc(repository: repo)
        ..add(EventFeedChanged(initialFeed)) // set feed dulu
        ..add(EventListStarted()), // baru load
      child: _EventsHomeView(initialFeed: initialFeed),
    );
  }
}

class _EventsHomeView extends StatefulWidget {
  final EventFeed initialFeed;
  const _EventsHomeView({required this.initialFeed});

  @override
  State<_EventsHomeView> createState() => _EventsHomeViewState();
}

class _EventsHomeViewState extends State<_EventsHomeView> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final title = widget.initialFeed == EventFeed.kampus
        ? 'Acara Kampus'
        : 'Acara Komunitas';

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          title,
          style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
        ),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: BlocBuilder<EventListBloc, EventListState>(
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async =>
                context.read<EventListBloc>().add(EventRefreshRequested()),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
              children: [
                _SearchField(
                  controller: _controller,
                  onChanged: (v) =>
                      context.read<EventListBloc>().add(EventQueryChanged(v)),
                ),
                const SizedBox(height: 12),
                const FilterBar(),
                const SizedBox(height: 16),

                // ---------------- Rekomendasi ----------------
                const SectionHeader(title: 'Rekomendasi', onSeeAll: null),
                const SizedBox(height: 8),
                if (state.status == EventListStatus.loading &&
                    state.items.isEmpty)
                  const _ShimmerList()
                else
                  _HorizontalCards(
                    items: state.items.where((e) => e.recommended).toList(),
                  ),

                const SizedBox(height: 16),

                // ---------------- Semua Acara (Grid) ----------------
                const SectionHeader(title: 'Semua Acara', onSeeAll: null),
                const SizedBox(height: 8),
                if (state.status == EventListStatus.loading &&
                    state.items.isEmpty)
                  const _ShimmerList()
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const itemMinWidth = 168.0;
                      final crossAxisCount =
                          (constraints.maxWidth / itemMinWidth)
                              .floor()
                              .clamp(2, 4);

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.items.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 10,
                          childAspectRatio: _gridAspectRatio(context),
                        ),
                        itemBuilder: (context, i) {
                          final e = state.items[i];
                          return EventGridCard(
                            item: e,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => EventDetailPage(item: e),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),

                if (state.status == EventListStatus.failure)
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: Text(
                      state.error ?? 'Gagal memuat',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.red,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Atur tinggi kartu grid agar tidak overflow di layar/scale kecil
  double _gridAspectRatio(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final scale = MediaQuery.of(context).textScaleFactor;

    double ratio = 0.60; // base
    if (w < 420) ratio -= 0.03;
    ratio -= (scale - 1.0) * 0.08;

    return ratio.clamp(0.50, 0.62);
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  const _SearchField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Cari Acara Unik',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.black.withOpacity(.03),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _HorizontalCards extends StatelessWidget {
  final List<EventItem> items;
  const _HorizontalCards({required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final e = items[i];
          return SizedBox(
            width: 300,
            child: EventCard(
              item: e,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => EventDetailPage(item: e),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ShimmerList extends StatelessWidget {
  const _ShimmerList();

  @override
  Widget build(BuildContext context) {
    return Column(children: List.generate(3, (_) => _ShimmerTile()));
  }
}

class _ShimmerTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.04),
        borderRadius: BorderRadius.circular(16),
      ),
      height: 110,
    );
  }
}
