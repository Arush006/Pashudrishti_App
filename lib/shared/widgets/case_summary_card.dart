import 'package:flutter/material.dart';
import 'glass_container.dart';

class CaseSummaryCard extends StatelessWidget {
  final String caseId;
  final String date;
  final String animalAndLocation;
  final String status;
  final String diseaseStatus;

  const CaseSummaryCard({
    super.key,
    required this.caseId,
    required this.date,
    required this.animalAndLocation,
    required this.status,
    required this.diseaseStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GlassContainer(
        padding: const EdgeInsets.all(16.0),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    caseId,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1D4ED8), fontSize: 12),
                  ),
                ),
                Text(date, style: const TextStyle(color: Colors.black54, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    animalAndLocation,
                    style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87, fontSize: 15),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _StatusBadge(status: status),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.monitor_heart_outlined, size: 15, color: Color(0xFF2563EB)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    diseaseStatus,
                    style: const TextStyle(color: Color(0xFF334155), fontSize: 13, fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final lower = status.toLowerCase();
    final isResolved = lower.contains('resolved') || lower.contains('हल');
    final isProgress = lower.contains('progress') || lower.contains('प्रगति');
    final Color fg = isResolved ? Colors.green.shade800 : (isProgress ? const Color(0xFF1D4ED8) : Colors.amber.shade900);
    final Color bg = isResolved ? Colors.green.shade50 : (isProgress ? const Color(0xFFEBF2FE) : Colors.amber.shade50);
    final Color border = isResolved ? Colors.green.shade300 : (isProgress ? Colors.blue.shade200 : Colors.amber.shade300);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Text(status, style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}
