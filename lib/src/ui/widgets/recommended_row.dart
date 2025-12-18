import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../kampus_dan_acara.dart'; // EventItem, EventFeed
import '../../bloc/event_list_bloc.dart';
import '../../bloc/event_list_state.dart';
import '../pages/event_detail/event_detail_page.dart';
import 'event_card.dart';

class RecommendedRow extends StatefulWidget {
  const RecommendedRow({super.key});

  @override
  State<RecommendedRow> createState() => _RecommendedRowState();
}

class _RecommendedRowState extends State<RecommendedRow> {
  EventFeed _currentFeed = EventFeed.kampus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Judul + toggle feed
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Text(
                'Rekomendasi',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              ChoiceChip(
                label: const Text('Kampus'),
                selected: _currentFeed == EventFeed.kampus,
                onSelected: (_) {
                  setState(() => _currentFeed = EventFeed.kampus);
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Komunitas'),
                selected: _currentFeed == EventFeed.komunitas,
                onSelected: (_) {
                  setState(() => _currentFeed = EventFeed.komunitas);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        SizedBox(
          height: 150, // tinggi baris; sesuaikan kalau perlu
          child: BlocBuilder<EventListBloc, EventListState>(
            builder: (context, state) {
              // ambil item recommended berdasarkan feed
              final items = state.items
                  .where((e) =>
                      e.recommended &&
                      e.feed == _currentFeed) // kampus / komunitas
                  .toList();

              if (items.isEmpty) {
                return Center(
                  child: Text(
                    'Belum ada rekomendasi',
                    style: theme.textTheme.bodySmall,
                  ),
                );
              }

              return ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final e = items[i];
                  // seperti Netflix: kartu agak lebar, ada yang “mengintip”
                  return SizedBox(
                    width: 280, // ubah 240–320 sesuai selera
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
              );
            },
          ),
        ),
      ],
    );
  }
}
