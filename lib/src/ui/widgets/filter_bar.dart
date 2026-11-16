import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'filter_sheet.dart';
import 'filter_result.dart';
import '../../bloc/event_list_bloc.dart';
import '../../bloc/event_list_event.dart';
import '../../bloc/event_list_state.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  Future<void> _openFilterSheet(BuildContext context, EventListState state) async {
    final res = await showModalBottomSheet<FilterResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(_).viewInsets.bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: FilterSheet(
            initialCategory: state.category,
            initialSchedule: state.schedule,
            initialEventType: state.eventType,
            initialLocation: state.location,
            initialUniversity: state.university,
          ),
        ),
      ),
    );

    if (res != null && context.mounted) {
      final bloc = context.read<EventListBloc>();
      bloc.add(
        EventFiltersChanged(
          category: res.category,
          schedule: res.schedule,
          eventType: res.eventType,
          location: res.location,
          university: res.university,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EventListBloc, EventListState>(
      builder: (context, state) {
        final hasActive = state.activeFilterCount > 0;

        final categoryLabel = (state.category != 'Semua' && state.category != 'Event')
            ? state.category
            : 'Kategori';
        final scheduleLabel = state.schedule != 'Semua' ? state.schedule : 'Jadwal';
        final typeLabel = state.eventType != 'Semua' ? state.eventType : 'Jenis Acara';

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              // 1. Slider icon button
              InkWell(
                onTap: () => _openFilterSheet(context, state),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 42,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: hasActive
                          ? const Color(0xFF0D62BF)
                          : const Color(0xFFE2E8F0),
                      width: 1.2,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.tune_rounded,
                        size: 20,
                        color: hasActive
                            ? const Color(0xFF0D62BF)
                            : const Color(0xFF4A5568),
                      ),
                      if (hasActive)
                        Positioned(
                          top: 5,
                          right: 5,
                          child: Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Color(0xFF0D62BF),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // 2. Kategori Pill
              _FilterPill(
                label: categoryLabel,
                isActive: state.category != 'Semua' && state.category != 'Event',
                onTap: () => _openFilterSheet(context, state),
              ),
              const SizedBox(width: 8),

              // 3. Jadwal Pill
              _FilterPill(
                label: scheduleLabel,
                isActive: state.schedule != 'Semua',
                onTap: () => _openFilterSheet(context, state),
              ),
              const SizedBox(width: 8),

              // 4. Jenis Acara Pill
              _FilterPill(
                label: typeLabel,
                isActive: state.eventType != 'Semua',
                onTap: () => _openFilterSheet(context, state),
              ),
              const SizedBox(width: 8),

              // 5. Clear filter chip if any is active
              if (hasActive)
                InkWell(
                  onTap: () {
                    context.read<EventListBloc>().add(const EventFiltersReset());
                  },
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFEF4444), width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.close_rounded, size: 16, color: Color(0xFFDC2626)),
                        SizedBox(width: 4),
                        Text(
                          'Hapus Filter',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFF0D62BF).withValues(alpha: 0.08)
              : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive
                ? const Color(0xFF0D62BF)
                : const Color(0xFFE2E8F0),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                color: isActive ? const Color(0xFF0D62BF) : const Color(0xFF4A5568),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: isActive ? const Color(0xFF0D62BF) : const Color(0xFF718096),
            ),
          ],
        ),
      ),
    );
  }
}
