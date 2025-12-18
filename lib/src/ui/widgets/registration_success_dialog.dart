import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RegistrationSuccessDialog extends StatelessWidget {
  final DateTime when;     // tanggal & jam acara
  final String? illustration; // optional: asset/network image

  const RegistrationSuccessDialog({
    super.key,
    required this.when,
    this.illustration,
  });

  String _indoDateTime(DateTime d) {
    final hari = ['', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'][d.weekday];
    final bulan = [
      'Januari','Februari','Maret','April','Mei','Juni',
      'Juli','Agustus','September','Oktober','November','Desember'
    ][d.month - 1];
    final jam = '${d.hour.toString().padLeft(2,'0')}:${d.minute.toString().padLeft(2,'0')}';
    return 'hari $hari, ${d.day} $bulan ${d.year} Pukul $jam';
    // kalau mau pakai intl: DateFormat("EEEE, d MMMM y 'Pukul' HH.mm", 'id_ID').format(d);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ilustrasi
            if (illustration != null && illustration!.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: illustration!.startsWith('http')
                    ? Image.network(illustration!, height: 120, fit: BoxFit.cover)
                    : Image.asset(illustration!, height: 120, fit: BoxFit.cover),
              ),
              const SizedBox(height: 12),
            ],

            Text(
              'Kamu Berhasil Mendaftar!',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Kamu telah mendaftar webinar di\n${_indoDateTime(when)}',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Selesai'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
