import 'package:flutter/material.dart';
import 'filter_result.dart';

class FilterSheet extends StatefulWidget {
  final String initialCategory;
  final String initialSchedule;
  final String initialEventType;
  final String initialLocation;
  final String initialUniversity;

  const FilterSheet({
    super.key,
    required this.initialCategory,
    required this.initialSchedule,
    required this.initialEventType,
    required this.initialLocation,
    this.initialUniversity = 'Semua',
  });

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late String _category;
  late String _schedule;
  late String _eventType;
  late String _location;
  late String _university;

  static const _categoryOpts = <String>[
    'Event',
    'Gratis',
    'Berbayar',
    'Sertifikat',
  ];

  static const _scheduleOpts = <String>[
    'Acara Minggu Ini',
    'Bulan Ini',
    'Bulan Depan',
  ];

  static const _eventTypeOpts = <String>[
    'Rekomendasi',
    'Workshop',
    'Bootcamp',
    'Pameran',
    'Bazar',
    'Musik',
    'Kompetisi',
    'Job Fair',
    'Food Fest',
    'Acara Gratis',
  ];

  static const _locationCityOpts = <String>[
    'Kab. Tangerang',
    'Kota Bekasi',
    'DKI Jakarta',
    'Jawa Barat',
    'Jawa Tengah',
  ];

  static const _universityOpts = <String>[
    'Universitas Budi Luhur',
    'Gunadarma',
    'UNSIKA',
    'UPI',
    'Telkom University',
  ];

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
    _schedule = widget.initialSchedule;
    _eventType = widget.initialEventType;
    _location = widget.initialLocation;
    _university = widget.initialUniversity;

    // Default 'Event' if nothing was selected
    if (_category == 'Semua' || _category.isEmpty) {
      _category = 'Event';
    }
  }

  void _popWithResult() {
    Navigator.pop(
      context,
      FilterResult(
        category: _category,
        schedule: _schedule,
        eventType: _eventType,
        location: _location,
        university: _university,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top drag indicator
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Title "Filter" and Close "X" button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filter',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  IconButton(
                    onPressed: _popWithResult,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 24,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // 1. Kategori
              const Text(
                'Kategori',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categoryOpts.map((opt) {
                  final isSelected = _category == opt;
                  return _FilterChipWidget(
                    label: opt,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _category = isSelected ? 'Semua' : opt;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // 2. Jadwal
              const Text(
                'Jadwal',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _scheduleOpts.map((opt) {
                  final isSelected = _schedule == opt;
                  return _FilterChipWidget(
                    label: opt,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _schedule = isSelected ? 'Semua' : opt;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // 3. Jenis Acara
              const Text(
                'Jenis Acara',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _eventTypeOpts.map((opt) {
                  final isSelected = _eventType == opt;
                  return _FilterChipWidget(
                    label: opt,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _eventType = isSelected ? 'Semua' : opt;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // 4. Lokasi
              const Text(
                'Lokasi',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Provinsi, Kabupaten, Kota',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _locationCityOpts.map((opt) {
                  final isSelected = _location == opt;
                  return _FilterChipWidget(
                    label: opt,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _location = isSelected ? 'Semua' : opt;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),

              const Text(
                'Universitas',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _universityOpts.map((opt) {
                  final isSelected = _university == opt;
                  return _FilterChipWidget(
                    label: opt,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _university = isSelected ? 'Semua' : opt;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Bottom Action Buttons: Reset & Terapkan
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Color(0xFF0D62BF)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _category = 'Event';
                          _schedule = 'Semua';
                          _eventType = 'Semua';
                          _location = 'Semua';
                          _university = 'Semua';
                        });
                      },
                      child: const Text(
                        'Reset',
                        style: TextStyle(
                          color: Color(0xFF0D62BF),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D62BF),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _popWithResult,
                      child: const Text(
                        'Terapkan',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

class _FilterChipWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChipWidget({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0D62BF) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? const Color(0xFF0D62BF) : const Color(0xFF2D3748),
            width: 1.1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? Colors.white : const Color(0xFF1E293B),
          ),
        ),
      ),
    );
  }
}
