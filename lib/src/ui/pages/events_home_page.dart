import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/event_models.dart';
import '../../data/event_repository.dart';
import '../../data/mock_event_repository.dart';
import '../widgets/section_header.dart';
import '../widgets/school_event_card.dart';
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
        ..add(EventFeedChanged(initialFeed))
        ..add(const EventListStarted()),
      child: const _EventsHomeView(),
    );
  }
}

class _EventsHomeView extends StatefulWidget {
  const _EventsHomeView();

  @override
  State<_EventsHomeView> createState() => _EventsHomeViewState();
}

class _EventsHomeViewState extends State<_EventsHomeView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(EventItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EventDetailPage(item: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        backgroundColor: const Color(0xFF0D62BF),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
          },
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
      body: BlocBuilder<EventListBloc, EventListState>(
        builder: (context, state) {
          final recommendedItems =
              state.items.where((e) => e.recommended).toList();

          return RefreshIndicator(
            color: const Color(0xFF0D62BF),
            onRefresh: () async {
              context.read<EventListBloc>().add(const EventRefreshRequested());
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
              children: [
                // 1. Search Bar
                _SearchField(
                  controller: _searchController,
                  onChanged: (v) {
                    context.read<EventListBloc>().add(EventQueryChanged(v));
                  },
                  onClear: () {
                    _searchController.clear();
                    context
                        .read<EventListBloc>()
                        .add(const EventQueryChanged(''));
                  },
                ),
                const SizedBox(height: 12),

                // 2. Filter Bar
                const FilterBar(),
                const SizedBox(height: 18),

                // 3. Rekomendasi
                if (recommendedItems.isNotEmpty) ...[
                  SectionHeader(
                    title: 'Rekomendasi',
                    onSeeAll: () {
                      context
                          .read<EventListBloc>()
                          .add(const EventTypeChanged('Rekomendasi'));
                    },
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 265,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: recommendedItems.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, i) {
                        final item = recommendedItems[i];
                        return SchoolEventCard(
                          item: item,
                          width: 154,
                          onTap: () => _openDetail(item),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // 4. Semua Acara
                SectionHeader(
                  title: 'Semua Acara',
                  onSeeAll: () {
                    context.read<EventListBloc>().add(const EventFiltersReset());
                  },
                ),
                const SizedBox(height: 10),

                if (state.status == EventListStatus.loading &&
                    state.items.isEmpty)
                  const _ShimmerGrid()
                else if (state.items.isEmpty)
                  _buildEmptyState()
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final itemWidth = (constraints.maxWidth - 12) / 2;
                      final aspectRatio = (itemWidth / 250).clamp(0.48, 0.58);

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.items.length,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: aspectRatio,
                        ),
                        itemBuilder: (context, i) {
                          final item = state.items[i];
                          return SchoolEventCard(
                            item: item,
                            onTap: () => _openDetail(item),
                          );
                        },
                      );
                    },
                  ),

                if (state.status == EventListStatus.failure)
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: Center(
                      child: Text(
                        state.error ?? 'Gagal memuat acara.',
                        style: const TextStyle(color: Colors.red),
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

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0D62BF).withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.event_busy_rounded,
              size: 48,
              color: Color(0xFF0D62BF),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Tidak ada acara ditemukan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Coba ubah kata kunci atau reset filter pencarian kamu.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0D62BF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              _searchController.clear();
              context.read<EventListBloc>().add(const EventFiltersReset());
            },
            child: const Text('Reset Filter', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF1E293B),
        ),
        decoration: InputDecoration(
          hintText: 'Cari Acara Unik',
          hintStyle: const TextStyle(
            fontSize: 14,
            color: Color(0xFF94A3B8),
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF64748B),
            size: 22,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Color(0xFF94A3B8),
                    size: 20,
                  ),
                  onPressed: onClear,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  const _ShimmerGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.60,
      ),
      itemBuilder: (_, __) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 80,
              height: 12,
              color: const Color(0xFFF1F5F9),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              height: 16,
              color: const Color(0xFFF1F5F9),
            ),
            const SizedBox(height: 6),
            Container(
              width: 60,
              height: 14,
              color: const Color(0xFFF1F5F9),
            ),
          ],
        ),
      ),
    );
  }
}
