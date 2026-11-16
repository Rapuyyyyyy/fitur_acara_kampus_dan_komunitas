import 'package:flutter/material.dart';
import '../../data/event_models.dart';
import 'package:intl/intl.dart';

class SchoolEventCard extends StatelessWidget {
  final EventItem item;
  final VoidCallback? onTap;
  final double? width;

  const SchoolEventCard({
    super.key,
    required this.item,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat('#,###', 'id_ID');

    final cardContent = Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Banner image
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 1.25,
              child: _buildBanner(item.bannerUrl),
            ),
          ),
          const SizedBox(height: 6),

          // Date & Time line: "Hari ini | 13.00"
          Text(
            '${item.dateDisplay}  |  ${item.timeDisplay}',
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w400,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Title: "Strategi Interview UI/ UX"
          SizedBox(
            height: 36,
            child: Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E293B),
                height: 1.25,
              ),
            ),
          ),
          const SizedBox(height: 4),

          // Sponsor / Organizer logos
          SizedBox(
            height: 18,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: _buildSponsorLogo(item),
            ),
          ),
          const SizedBox(height: 4),

          // Thin divider
          const Divider(
            height: 1,
            thickness: 0.8,
            color: Color(0xFFF1F5F9),
          ),
          const SizedBox(height: 4),

          // Price row: "Rp 200.000 Gratis" or "Rp 250.000"
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                if (item.originalPrice != null && item.originalPrice! > 0) ...[
                  Text(
                    'Rp ${currencyFormatter.format(item.originalPrice)}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF94A3B8),
                      decoration: TextDecoration.lineThrough,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
                if (item.priceType == EventPriceType.free || item.price == 0)
                  const Text(
                    'Gratis',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF00A76F),
                    ),
                  )
                else
                  Text(
                    'Rp ${currencyFormatter.format(item.price)}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0D62BF),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: cardContent,
    );
  }

  Widget _buildBanner(String url) {
    if (url.startsWith('assets/')) {
      return Image.asset(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _errorPlaceholder(),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _errorPlaceholder(),
    );
  }

  Widget _errorPlaceholder() {
    return Container(
      color: const Color(0xFFF1F5F9),
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_outlined,
        color: Color(0xFF94A3B8),
      ),
    );
  }

  Widget _buildSponsorLogo(EventItem item) {
    if (item.sponsorLogoUrl != null && item.sponsorLogoUrl!.isNotEmpty) {
      if (item.sponsorLogoUrl!.startsWith('assets/')) {
        return Image.asset(
          item.sponsorLogoUrl!,
          height: 18,
          fit: BoxFit.contain,
          alignment: Alignment.centerLeft,
          errorBuilder: (_, __, ___) => _fallbackLogo(item),
        );
      }
      return Image.network(
        item.sponsorLogoUrl!,
        height: 18,
        fit: BoxFit.contain,
        alignment: Alignment.centerLeft,
        errorBuilder: (_, __, ___) => _fallbackLogo(item),
      );
    }
    return _fallbackLogo(item);
  }

  Widget _fallbackLogo(EventItem item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: const Color(0xFF0D62BF).withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.school,
            size: 10,
            color: Color(0xFF0D62BF),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          item.organizer,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
