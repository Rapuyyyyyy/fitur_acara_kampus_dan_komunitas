import 'package:flutter/material.dart';
import '../../data/event_models.dart';
import 'school_event_card.dart';

class EventCard extends StatelessWidget {
  final EventItem item;
  final VoidCallback? onTap;
  final double? width;

  const EventCard({
    super.key,
    required this.item,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SchoolEventCard(
      item: item,
      onTap: onTap,
      width: width,
    );
  }
}
