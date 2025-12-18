import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'filter_sheet.dart';
import 'filter_result.dart';
import '../../bloc/event_list_bloc.dart';
import '../../bloc/event_list_event.dart';
import '../../bloc/event_list_state.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EventListBloc, EventListState>(
      builder: (context, state) {
        final activeChips = <_ChipMeta>[];
        if (state.category != 'Semua') {
          activeChips.add(_ChipMeta(state.category, () {
            context
                .read<EventListBloc>()
                .add(const EventCategoryChanged('Semua'));
          }));
        }
        if (state.schedule != 'Semua') {
          activeChips.add(_ChipMeta(state.schedule, () {
            context
                .read<EventListBloc>()
                .add(const EventScheduleChanged('Semua'));
          }));
        }
        if (state.eventType != 'Semua') {
          activeChips.add(_ChipMeta(state.eventType, () {
            context.read<EventListBloc>().add(const EventTypeChanged('Semua'));
          }));
        }
        if (state.location != 'Semua') {
          activeChips.add(_ChipMeta(state.location, () {
            context
                .read<EventListBloc>()
                .add(const EventLocationChanged('Semua'));
          }));
        }

        final hasActive = activeChips.isNotEmpty;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const SizedBox(width: 8),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.withValues(alpha: .12),
                  foregroundColor: Colors.blue,
                  shape: const StadiumBorder(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                ),
                onPressed: () async {
                  final res = await showModalBottomSheet<FilterResult>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (_) => Padding(
                      padding: EdgeInsets.only(
                          bottom: MediaQuery.of(_).viewInsets.bottom),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 600),
                        child: FilterSheet(
                          initialCategory: state.category,
                          initialSchedule: state.schedule,
                          initialEventType: state.eventType,
                          initialLocation: state.location,
                        ),
                      ),
                    ),
                  );

                  if (res != null) {
                    final bloc = context.read<EventListBloc>();
                    bloc.add(EventCategoryChanged(res.category));
                    bloc.add(EventScheduleChanged(res.schedule));
                    bloc.add(EventTypeChanged(res.eventType));
                    bloc.add(EventLocationChanged(res.location));
                  }
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(Icons.filter_alt),
                    if (hasActive)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            activeChips.length.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                label: const Text('Filter'),
              ),
              const SizedBox(width: 8),

              // chip aktif yang bisa di-clear satu-satu
              Wrap(
                spacing: 8,
                children: [
                  for (final c in activeChips)
                    InputChip(
                      label: Text(c.label),
                      onDeleted: c.onClear,
                      backgroundColor: Colors.blue.withValues(alpha: .12),
                      labelStyle: const TextStyle(color: Colors.blue),
                      deleteIconColor: Colors.blue,
                      shape: const StadiumBorder(),
                    ),
                ],
              ),
              const SizedBox(width: 8),
            ],
          ),
        );
      },
    );
  }
}

class _ChipMeta {
  final String label;
  final VoidCallback onClear;
  _ChipMeta(this.label, this.onClear);
}
