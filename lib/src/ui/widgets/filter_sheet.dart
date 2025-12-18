import 'package:flutter/material.dart';
import 'filter_result.dart';

class FilterSheet extends StatefulWidget {
  final String initialCategory;
  final String initialSchedule;
  final String initialEventType;
  final String initialLocation;

  const FilterSheet({
    super.key,
    required this.initialCategory,
    required this.initialSchedule,
    required this.initialEventType,
    required this.initialLocation,
  });

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late String _category;
  late String _schedule;
  late String _eventType;
  late String _location;

  // === Opsi final (sinkron dengan repository & tag) ===
  static const _categoryOpts = <String>[
    'Semua',
    'Akademik',
    'Karier',
    'Seminar',
    'Kesenian',
    'Teknologi',
    'Sosial',
    'Olahraga',
    'Hiburan',
    'Malam',
    'Entrepreneurship',
  ];

  static const _scheduleOpts = <String>[
    'Semua',
    'Hari ini',
    'Minggu ini',
    'Bulan ini',
    'Bulan depan',
  ];

  // (optional) jenis acara generik — saat ini tidak dipakai di repo, tapi aman disimpan
  static const _eventTypeOpts = <String>[
    'Semua',
    'Webinar',
    'Workshop',
    'Bootcamp',
    'Pameran',
    'Kompetisi',
    'Job Fair',
    'Bazar',
    'Music',
  ];

  static const _locationOpts = <String>[
    'Semua',
    'DKI Jakarta',
    'Kota Bekasi',
    'Kab. Tangerang',
    'Jawa Barat',
    'Jawa Tengah',
  ];

  @override
  void initState() {
    super.initState();
    _category = _categoryOpts.contains(widget.initialCategory)
        ? widget.initialCategory
        : 'Semua';
    _schedule = _scheduleOpts.contains(widget.initialSchedule)
        ? widget.initialSchedule
        : 'Semua';
    _eventType = _eventTypeOpts.contains(widget.initialEventType)
        ? widget.initialEventType
        : 'Semua';
    _location = _locationOpts.contains(widget.initialLocation)
        ? widget.initialLocation
        : 'Semua';
  }

  @override
  Widget build(BuildContext context) {
    final title = Text(
      'Filter',
      style: Theme.of(context)
          .textTheme
          .titleLarge
          ?.copyWith(fontWeight: FontWeight.w800),
    );

    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(child: Center(child: title)),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Kategori
              _Section(
                title: 'Kategori',
                child: _ChipGroup(
                  options: _categoryOpts,
                  value: _category,
                  onChanged: (v) => setState(() => _category = v),
                ),
              ),

              // Jadwal
              _Section(
                title: 'Jadwal',
                child: _ChipGroup(
                  options: _scheduleOpts,
                  value: _schedule,
                  onChanged: (v) => setState(() => _schedule = v),
                ),
              ),

              // Jenis Acara
              _Section(
                title: 'Jenis Acara',
                child: _ChipGroup(
                  options: _eventTypeOpts,
                  value: _eventType,
                  onChanged: (v) => setState(() => _eventType = v),
                ),
              ),

              // Lokasi
              _Section(
                title: 'Lokasi',
                subtitle: 'Provinsi, Kabupaten, Kota',
                child: _ChipGroup(
                  options: _locationOpts,
                  value: _location,
                  onChanged: (v) => setState(() => _location = v),
                ),
              ),

              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _category = 'Semua';
                          _schedule = 'Semua';
                          _eventType = 'Semua';
                          _location = 'Semua';
                        });
                      },
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          FilterResult(
                            category: _category,
                            schedule: _schedule,
                            eventType: _eventType,
                            location: _location,
                          ),
                        );
                      },
                      child: const Text('Terapkan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  const _Section({required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.black.withOpacity(.08)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
          ],
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _ChipGroup extends StatelessWidget {
  final List<String> options;
  final String value;
  final ValueChanged<String> onChanged;
  const _ChipGroup({
    required this.options,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final o in options)
          ChoiceChip(
            label: Text(o),
            selected: value == o,
            onSelected: (_) => onChanged(o),
            selectedColor: scheme.primary,
            labelStyle: TextStyle(
              color: value == o ? scheme.onPrimary : null,
            ),
            shape: const StadiumBorder(),
          ),
      ],
    );
  }
}
