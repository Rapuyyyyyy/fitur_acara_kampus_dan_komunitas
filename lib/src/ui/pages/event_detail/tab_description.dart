import 'package:flutter/material.dart';

class DescriptionTab extends StatelessWidget {
  final String description;
  final List<String> benefits;
  final List<String> additional;
  final String? imageUrl;

  const DescriptionTab({
    super.key,
    required this.description,
    required this.benefits,
    required this.additional,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        if (imageUrl != null && imageUrl!.isNotEmpty) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(imageUrl!, height: 180, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
        ],
        Text('Deskripsi Acara',
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(description),
        const SizedBox(height: 16),
        Text('Apa yang kamu dapat?',
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        ...benefits.map((e) => _Bullet(text: e)),
        const SizedBox(height: 16),
        Text('Informasi Tambahan',
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        ...additional.map((e) => _Bullet(text: e)),
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet({required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
