import 'package:flutter/material.dart';
import '../../data/event_models.dart';
import 'event_price_badge.dart';

class EventGridCard extends StatelessWidget {
  const EventGridCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final EventItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black.withOpacity(.04)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================== Banner ==================
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: 16 / 11, // tinggi proporsional
                child: Image.network(
                  item.bannerUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.black12,
                    alignment: Alignment.center,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
            ),

            // ================== Body ==================
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Tanggal singkat ---
                  Text(
                    _dateShort(item.start),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.hintColor,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),

                  // --- Judul (maks 2 baris) ---
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // --- Tags + Harga ---
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final t in item.tags.take(2))
                        _Chip(
                          text: t.icon.isNotEmpty
                              ? '${t.icon} ${t.label}'
                              : t.label,
                        ),
                      EventPriceBadge(type: item.priceType, price: item.price),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Format tanggal pendek
  String _dateShort(DateTime start) {
    String two(int n) => n.toString().padLeft(2, '0');
    const m = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des'
    ];
    final md = '${two(start.day)} ${m[start.month - 1]} ${start.year}';
    final hhmm = '${two(start.hour)}:${two(start.minute)}';
    return '$md  |  $hhmm';
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.04),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 11),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
