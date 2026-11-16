import 'package:flutter/material.dart';
import '../../data/event_models.dart';
import 'school_event_card.dart';

class EventGridCard extends StatelessWidget {
  final EventItem item;
  final VoidCallback? onTap;

  const EventGridCard({
    super.key,
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SchoolEventCard(
      item: item,
      onTap: onTap,
    );
  }
}
