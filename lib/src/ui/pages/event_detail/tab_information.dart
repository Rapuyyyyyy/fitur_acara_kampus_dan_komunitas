import 'package:flutter/material.dart';
import '../../widgets/ticket_card.dart';

class InformationTab extends StatelessWidget {
  final String orderType;
  final String orderDate;
  final String orderTime;
  final String location;
  final String eventDate;
  final String eventTime;

  const InformationTab({
    super.key,
    required this.orderType,
    required this.orderDate,
    required this.orderTime,
    required this.location,
    required this.eventDate,
    required this.eventTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Detail Acara',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 12),

        // Ticket Card 1: Pemesanan Tiket
        TicketCard(
          title: 'Pemesanan Tiket',
          rows: [
            ('Pemesanan Tiket', orderType, true),
            ('Tanggal', orderDate, false),
            ('Jam', orderTime, false),
          ],
        ),
        const SizedBox(height: 14),

        // Ticket Card 2: Acara
        TicketCard(
          title: 'Acara',
          rows: [
            ('Lokasi Acara', location, true),
            ('Tanggal', eventDate, false),
            ('Jam', eventTime, false),
          ],
        ),
      ],
    );
  }
}
