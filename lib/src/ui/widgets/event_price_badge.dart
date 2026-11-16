import 'package:flutter/material.dart';
import '../../data/event_models.dart';
import 'package:intl/intl.dart';
// import '../../bloc/event_list_bloc.dart';
// import '../../bloc/event_list_event.dart';
// import '../../bloc/event_list_state.dart';

class EventPriceBadge extends StatelessWidget {
  final EventPriceType type;
  final int? price;
  const EventPriceBadge({super.key, required this.type, this.price});

  @override
  Widget build(BuildContext context) {
    final text = type == EventPriceType.free
        ? 'Gratis'
        : (price != null
              ? 'Rp ${NumberFormat('#,###', 'id_ID').format(price)}'
              : 'Berbayar');
    final color = type == EventPriceType.free ? Colors.green : Colors.blueGrey;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: .3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
